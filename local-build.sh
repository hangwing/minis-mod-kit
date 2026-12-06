#!/bin/bash
# Minis Mod Kit 本地构建脚本
# 在 macOS 上运行，需要 Xcode 15.4+ 和相关依赖
# 适配 TrollStore 安装 (iOS 15.0-17.0, iPhone 15 Pro)

set -euo pipefail

# 配置
MIN_IOS_VERSION="${MIN_IOS_VERSION:-15.0}"
BUILD_CONFIG="${BUILD_CONFIG:-Release}"
WORK_DIR="$(cd "$(dirname "$0")" && pwd)"
UPSTREAM_DIR="$WORK_DIR/OpenMinis"
MOD_KIT_DIR="$WORK_DIR/minis-mod-kit"
BUILD_DIR="$UPSTREAM_DIR/src/ios/build"
IPA_OUTPUT_DIR="$BUILD_DIR/ipa"

echo "========================================="
echo "Minis Mod Kit TrollStore IPA Builder"
echo "========================================="
echo "Minimum iOS Version: $MIN_IOS_VERSION"
echo "Build Config: $BUILD_CONFIG"
echo "Work Dir: $WORK_DIR"
echo ""

# 检查依赖
check_dependencies() {
    echo "[*] Checking dependencies..."
    
    # Xcode
    if ! command -v xcodebuild &> /dev/null; then
        echo "ERROR: xcodebuild not found. Install Xcode from App Store."
        exit 1
    fi
    
    # Homebrew packages
    for pkg in ninja llvm libarchive pkg-config meson go ldid; do
        if ! brew list "$pkg" &>/dev/null; then
            echo "Installing $pkg..."
            brew install "$pkg"
        fi
    done
    
    # Python meson
    if ! pip3 show meson &>/dev/null; then
        pip3 install meson
    fi
    
    echo "[*] Dependencies OK"
}

# 克隆仓库
clone_repos() {
    echo "[*] Cloning repositories..."
    
    if [ ! -d "$UPSTREAM_DIR" ]; then
        git clone --recurse-submodules https://github.com/OpenMinis/OpenMinis.git "$UPSTREAM_DIR"
    else
        echo "OpenMinis already exists, updating..."
        cd "$UPSTREAM_DIR"
        git pull
        git submodule update --init --recursive
    fi
    
    if [ ! -d "$MOD_KIT_DIR" ]; then
        git clone https://github.com/hangwing/minis-mod-kit.git "$MOD_KIT_DIR"
    else
        echo "minis-mod-kit already exists, updating..."
        cd "$MOD_KIT_DIR"
        git pull
    fi
}

# 集成 mod-kit
integrate_modkit() {
    echo "[*] Integrating minis-mod-kit into OpenMinis..."
    cd "$UPSTREAM_DIR"
    python3 "$MOD_KIT_DIR/build/integrate.py" \
        --upstream . \
        --repo "$MOD_KIT_DIR"
}

# 更新最低 iOS 版本
update_min_ios() {
    echo "[*] Updating MinimumOSVersion to $MIN_IOS_VERSION..."
    PLIST="$UPSTREAM_DIR/src/ios/Info.plist"
    /usr/libexec/PlistBuddy -c "Set :MinimumOSVersion $MIN_IOS_VERSION" "$PLIST"
    /usr/libexec/PlistBuddy -c "Print :MinimumOSVersion" "$PLIST"
}

# 构建原生依赖
build_native_deps() {
    echo "[*] Building native dependencies..."
    cd "$UPSTREAM_DIR"
    
    echo "[*] Building LAME..."
    ./deps/build_lame.sh
    
    echo "[*] Building FFmpeg..."
    ./deps/build_ffmpeg.sh
    
    echo "[*] Building iSH..."
    ./deps/build_ish.sh
    
    echo "[*] Preparing Alpine rootfs..."
    ./deps/prepare_alpine_rootfs.sh
    
    echo "[*] Building rclone for iOS..."
    ./deps/build_rclone_ios.sh
}

# 配置 ProviderCustomization
setup_customization() {
    echo "[*] Setting up ProviderCustomization..."
    cd "$UPSTREAM_DIR/src/ios/Configs"
    if [ ! -f "ProviderCustomization.xcconfig" ]; then
        cp ProviderCustomization.xcconfig.example ProviderCustomization.xcconfig
    fi
}

# 构建 IPA
build_ipa() {
    echo "[*] Building IPA..."
    cd "$UPSTREAM_DIR/src/ios"
    
    # 清理旧构建
    rm -rf "$BUILD_DIR"
    mkdir -p "$BUILD_DIR"
    
    # Archive
    xcodebuild -project Minis.xcodeproj \
        -scheme Minis \
        -configuration "$BUILD_CONFIG" \
        -destination 'generic/platform=iOS' \
        -archivePath "$BUILD_DIR/Minis.xcarchive" \
        CODE_SIGNING_ALLOWED=NO \
        CODE_SIGN_IDENTITY="" \
        CODE_SIGNING_REQUIRED=NO \
        clean archive
    
    # Export
    cat > "$BUILD_DIR/ExportOptions.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0>
<dict>
    <key>method</key>
    <string>ad-hoc</string>
    <key>compileBitcode</key>
    <false/>
    <key>stripSwiftSymbols</key>
    <true/>
    <key>thinning</key>
    <string><none></string>
</dict>
</plist>
EOF
    
    xcodebuild -exportArchive \
        -archivePath "$BUILD_DIR/Minis.xcarchive" \
        -exportPath "$IPA_OUTPUT_DIR" \
        -exportOptionsPlist "$BUILD_DIR/ExportOptions.plist"
}

# TrollStore 签名
sign_for_trollstore() {
    echo "[*] Signing IPA for TrollStore..."
    
    IPA_PATH=$(find "$IPA_OUTPUT_DIR" -name "*.ipa" | head -1)
    if [ -z "$IPA_PATH" ]; then
        echo "ERROR: No IPA found in $IPA_OUTPUT_DIR"
        exit 1
    fi
    
    echo "Found IPA: $IPA_PATH"
    
    WORK_DIR=$(mktemp -d)
    cd "$WORK_DIR"
    
    # 解压 IPA
    unzip -q "$IPA_PATH"
    
    # 找到 .app
    APP_PATH=$(find . -name "*.app" -type d | head -1)
    if [ -z "$APP_PATH" ]; then
        echo "ERROR: No .app found in IPA"
        exit 1
    fi
    
    echo "App path: $APP_PATH"
    
    # 获取 Bundle ID 和 Team ID
    BUNDLE_ID=$(/usr/libexec/PlistBuddy -c "Print :CFBundleIdentifier" "$APP_PATH/Info.plist")
    TEAM_ID="$(echo "$BUNDLE_ID" | cut -d'.' -f1)"  # 简化处理
    
    # 创建 TrollStore entitlements
    cat > trollstore.entitlements << ENTEOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>application-identifier</key>
    <string>${TEAM_ID}.${BUNDLE_ID}</string>
    <key>com.apple.developer.team-identifier</key>
    <string>${TEAM_ID}</string>
    <key>get-task-allow</key>
    <true/>
    <key>platform-application</key>
    <true/>
    <key>com.apple.private.security.no-container</key>
    <true/>
    <key>com.apple.security.get-task-allow</key>
    <true/>
    <key>com.apple.security.cs.allow-jit</key>
    <true/>
    <key>com.apple.security.cs.allow-unsigned-executable-memory</key>
    <true/>
    <key>com.apple.security.cs.allow-dyld-environment-variables</key>
    <true/>
    <key>com.apple.security.cs.debugger</key>
    <true/>
    <key>run-unsigned-code</key>
    <true/>
    <key>task_for_pid-allow</key>
    <true/>
</dict>
</plist>
ENTEOF
    
    # 移除现有签名
    codesign --remove-signature "$APP_PATH" 2>/dev/null || true
    
    # 签名所有 Mach-O 文件
    echo "[*] Signing Mach-O binaries..."
    find "$APP_PATH" -type f | while read -r file; do
        if file "$file" | grep -q "Mach-O"; then
            ldid -S trollstore.entitlements "$file" 2>/dev/null || \
            codesign -f -s - --entitlements trollstore.entitlements "$file" 2>/dev/null || true
        fi
    done
    
    # 签名主可执行文件
    EXECUTABLE=$(basename "$APP_PATH" .app)
    ldid -S trollstore.entitlements "$APP_PATH/$EXECUTABLE" 2>/dev/null || \
    codesign -f -s - --entitlements trollstore.entitlements "$APP_PATH/$EXECUTABLE" 2>/dev/null || true
    
    # 重新打包
    OUTPUT_IPA="Minis-ModKit-TrollStore-${MIN_IOS_VERSION}.ipa"
    zip -qr "$OUTPUT_IPA" Payload
    
    # 复制回构建目录
    cp "$OUTPUT_IPA" "$IPA_OUTPUT_DIR/"
    
    echo ""
    echo "========================================="
    echo "✅ Build Complete!"
    echo "========================================="
    echo "Signed IPA: $IPA_OUTPUT_DIR/$OUTPUT_IPA"
    echo "Size: $(ls -lh "$IPA_OUTPUT_DIR/$OUTPUT_IPA" | awk '{print $5}')"
    echo ""
    echo "Install via TrollStore / TrollStore 2 / Misaka / SideStore"
}

# 主流程
main() {
    check_dependencies
    clone_repos
    integrate_modkit
    update_min_ios
    build_native_deps
    setup_customization
    build_ipa
    sign_for_trollstore
}

main "$@"
