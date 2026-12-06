# Minis Mod Kit - TrollStore IPA 构建与安装指南

## 📋 项目概述

基于 **OpenMinis** + **minis-mod-kit** 构建的功能增强版 IPA，专为 **TrollStore / TrollStore 2 / Misaka / SideStore** 永久签名安装设计。

### ✨ 包含功能模块 (17 个)

| 编号 | 功能 | 说明 |
|------|------|------|
| 01 | **Dynamic Injector** | FuckDynamicInjector 通用注入引擎 |
| 02 | **KFD Trustcache** | 内核信任缓存绕过 (iOS 15-16.6.1) |
| 03 | **Host Access** | 宿主文件系统访问 (host_file, host_access) |
| 04 | **Hook Compiler** | Hook 配置编译为可注入 dylib |
| 05 | **Reverse Toolchain** | r2_execute, binutils_query, file_query |
| 06 | **MITM Proxy** | 中间人代理拦截 |
| 07 | **Persona Injection** | 人格注入系统 |
| 08 | **Stealth JS** | 隐身 JavaScript 执行 |
| 09 | **Relay Quota** | 中继配额管理 |
| 10 | **Cloud Backup** | 云端备份 (rclone 支持) |
| 11 | **Live Activity** | 灵动岛/实时活动 |
| 12 | **Decryptor** | 解密工具 |
| 13 | **Sideload Toolkit** | 侧载工具集 |
| 14 | **Branding** | 自定义品牌 |
| 15 | **GitHub Connection** | GitHub 集成 |
| 16 | **Terminal** | 终端模拟器 |
| 17 | **Context Window** | 上下文窗口管理 |

---

## 🎯 兼容性

| 设备 | iOS 版本 | TrollStore 版本 | 状态 |
|------|----------|-----------------|------|
| iPhone 15 Pro | 17.0 | TrollStore 2 | ✅ 支持 |
| iPhone 14/13/12 系列 | 15.0 - 16.6.1 | TrollStore | ✅ 支持 |
| iPhone 11/XS 系列 | 15.0 - 16.6.1 | TrollStore | ✅ 支持 |
| 所有设备 | 14.0 - 15.4.1 | TrollStore | ✅ 支持 (需 KFD) |

> **注意**: iPhone 15 Pro 出厂即 iOS 17.0，仅支持 **TrollStore 2** (需要 iOS 17.0 专用版本)

---

## 🛠️ 构建方式

### 方式一：GitHub Actions 云端构建 (推荐，无需 macOS)

#### 1. 触发构建
仓库已配置 GitHub Actions 工作流，直接触发即可：
- 进入 **Actions** → **Build Minis Mod Kit IPA for TrollStore** → **Run workflow**
- 选择最低 iOS 版本：`15.0` (推荐，兼容性最好) 或 `17.0` (仅 iPhone 15 Pro)
- 选择构建配置：`Release` (推荐)
- 点击 **Run workflow**

#### 2. 下载 IPA
- 构建完成后（约 30-60 分钟），在 **Artifacts** 或 **Releases** 页面下载 `Minis-ModKit-TrollStore-*.ipa`

---

### 方式二：本地 macOS 构建 (需 Xcode 15.4+)

#### 系统要求
- macOS 14+ (Sonoma/Ventura)
- Xcode 15.4+ (Apple Silicon 强烈推荐)
- Homebrew、Git、Python 3

#### 一键构建
```bash
# 1. 下载构建脚本
curl -O https://raw.githubusercontent.com/hangwing/minis-mod-kit/main/local-build.sh
chmod +x local-build.sh

# 2. 设置环境变量 (可选)
export MIN_IOS_VERSION=15.0  # 或 17.0
export BUILD_CONFIG=Release

# 3. 运行构建 (约 30-60 分钟)
./local-build.sh
```

#### 构建产物
```
OpenMinis/src/ios/build/ipa/Minis-ModKit-TrollStore-15.0.ipa
```

---

## 📱 安装方法

### 前置条件
- 已安装 **TrollStore 2** (iOS 17.0) 或 **TrollStore** (iOS 15.0-16.6.1)
- 或 **Misaka** / **SideStore** / **Sideloadly** (需重签)

### 安装步骤

#### 使用 TrollStore 2 (iOS 17.0)
1. 将 IPA 传输到手机 (AirDrop / iCloud / 网页下载)
2. 打开 **TrollStore 2** App
3. 点击 **+** → 选择 IPA 文件
4. 等待安装完成
5. 在主屏幕找到 **Minis** 图标启动

#### 使用 Misaka
1. 打开 **Misaka** → **Apps** → **Install IPA**
2. 选择 IPA 文件
3. 启用 "Permanent Sign" (永久签名)
4. 安装完成

#### 使用 SideStore
1. 打开 **SideStore** → **+** → **Install IPA**
2. 选择文件安装
3. SideStore 会自动处理签名

---

## ⚙️ 首次运行配置

启动 App 后：

1. **授予权限**：
   - 文件访问权限 (Host Access 功能需要)
   - 网络权限 (MITM Proxy、Cloud Backup 需要)

2. **配置 ProviderCustomization** (可选)：
   - Anthropic API Key / OpenAI API Key 等
   - 在设置中配置或编辑 `ProviderCustomization.xcconfig` 重新构建

3. **启用逆向功能**：
   - 设置 → **逆向功能** 入口
   - 可使用：动态注入、Hook 编译、逆向工具链、宿主访问等

---

## 🔧 故障排除

### 常见问题

| 问题 | 解决方案 |
|------|----------|
| 安装后闪退 | 检查 TrollStore 版本匹配 iOS 版本；重新安装 |
| 逆向功能不可用 | 确保在设置中启用了"逆向功能"；检查权限 |
| Host Access 失败 | 确保授予了文件访问权限；iOS 17 需要 TrollStore 2 |
| KFD 功能报错 | 仅支持 iOS 15.0-16.6.1；iOS 17 不支持 KFD |
| 签名验证失败 | 重新下载 IPA；确保使用永久签名工具安装 |

### 日志查看
- TrollStore 安装日志：TrollStore App → Logs
- App 运行日志：设置 → 诊断 → 日志
- 控制台日志：连接电脑用 Console.app 查看

---

## 📦 文件说明

```
minis-mod-kit/
├── .github/workflows/build-ipa.yml  # GitHub Actions 工作流
├── local-build.sh                    # macOS 本地构建脚本
├── INSTALL_GUIDE.md                  # 本文档
├── build/                            # 构建集成脚本
├── core/                             # 核心模块
├── features/                         # 17 个功能模块
└── shared/                           # 共享资源
```

---

## 🔗 相关链接

- **OpenMinis**: https://github.com/OpenMinis/OpenMinis
- **minis-mod-kit**: https://github.com/hangwing/minis-mod-kit
- **TrollStore**: https://github.com/opa334/TrollStore
- **TrollStore 2**: https://github.com/opa334/TrollStore (iOS 17 分支)
- **Misaka**: https://github.com/Misaka-ios/Misaka

---

## ⚖️ 许可证

- OpenMinis: GPL-3.0
- minis-mod-kit: GPL-3.0
- iSH: GPL-3.0
- PRoot: GPL-2.0
- FFmpeg: LGPL-2.1

构建产物仅供个人研究学习使用，请遵守相关开源协议。

---

## 💡 提示

> **iPhone 15 Pro (iOS 17.0) 用户**：必须使用 **TrollStore 2** (iOS 17 专用版)，普通 TrollStore 不支持 iOS 17。建议构建时选择 `MIN_IOS_VERSION=17.0`。

> **其他设备 (iOS 15-16.6.1)**：使用普通 **TrollStore**，构建选择 `MIN_IOS_VERSION=15.0` 兼容性最佳。

> **永久签名原理**：工作流使用 `ldid` 配合 `platform-application` + `run-unsigned-code` entitlements 实现 TrollStore 兼容的永久签名，无需苹果开发者账号。
