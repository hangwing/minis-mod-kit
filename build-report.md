# 构建失败 Mon Dec  7 08:05:42 UTC 2026

- 上游: 1a71df0 2026-10-26 19:16:16 +0800
- 失败 step: 见 Actions 页面标红的那一步

## lame.log（尾部 60 行）
```
make[2]: Nothing to be done for `install-data-am'.
Making install in Dll
make[2]: Nothing to be done for `install-exec-am'.
make[2]: Nothing to be done for `install-data-am'.
Making install in doc
Making install in html
make[3]: Nothing to be done for `install-exec-am'.
 ../.././install-sh -c -d '/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/share/doc/lame/html'
 /usr/bin/install -c -m 644 about.html abr.html cbr.html contact.html contributors.html detailed.html history.html index.html introduction.html links.html list.html ms_stereo.html usage.html vbr.html '/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/share/doc/lame/html'
Making install in man
make[3]: Nothing to be done for `install-exec-am'.
 ../.././install-sh -c -d '/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/share/man/man1'
 /usr/bin/install -c -m 644 lame.1 '/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/share/man/man1'
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
Making install in include
make[2]: Nothing to be done for `install-exec-am'.
 .././install-sh -c -d '/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/include/lame'
 /usr/bin/install -c -m 644 lame.h '/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/include/lame'
Making install in misc
make[2]: Nothing to be done for `install-exec-am'.
make[2]: Nothing to be done for `install-data-am'.
Making install in dshow
make[2]: Nothing to be done for `install-exec-am'.
make[2]: Nothing to be done for `install-data-am'.
Making install in ACM
Making install in ADbg
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
Making install in ddk
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
Making install in tinyxml
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
Making install in mac
make[2]: Nothing to be done for `install-exec-am'.
make[2]: Nothing to be done for `install-data-am'.
Making install in macosx
Making install in English.lproj
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
Making install in LAME.xcodeproj
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
make[3]: Nothing to be done for `install-exec-am'.
make[3]: Nothing to be done for `install-data-am'.
Making install in vc_solution
make[2]: Nothing to be done for `install-exec-am'.
make[2]: Nothing to be done for `install-data-am'.
make[2]: Nothing to be done for `install-exec-am'.
make[2]: Nothing to be done for `install-data-am'.
[0;32m✅ LAME 3.100 built successfully[0m

  Static library: /Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/lib/libmp3lame.a
  Headers:        /Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/include/lame/lame.h

/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/lame-build/lib/libmp3lame.a: current ar archive random library
```
## ffmpeg.log（尾部 60 行）
```
fftools/opt_common.c:1017:22: note: use '==' to turn this assignment into an equality comparison
 1017 |     while (ch_layout = av_channel_layout_standard(&iter)) {
      |                      ^
      |                      ==
2 warnings generated.
[0;34mℹ️    Compiling fftools/fftools_stdio_redirect.c...[0m
[0;32m✅ fftools built (14 source files)[0m
[0;34mℹ️  Packaging individual .framework bundles + FFmpeg.framework...[0m
[0;34mℹ️  Found: libavcodec.60.31.102.dylib[0m
[0;34mℹ️  Found: libavformat.60.16.100.dylib[0m
[0;34mℹ️  Found: libavutil.58.29.100.dylib[0m
[0;34mℹ️  Found: libavfilter.9.12.100.dylib[0m
[0;34mℹ️  Found: libswresample.4.12.100.dylib[0m
[0;34mℹ️  Found: libswscale.7.5.100.dylib[0m
[0;34mℹ️  Creating libavcodec.framework...[0m
[0;32m✅ libavcodec.framework created[0m
[0;34mℹ️  Creating libavformat.framework...[0m
[0;32m✅ libavformat.framework created[0m
[0;34mℹ️  Creating libavutil.framework...[0m
[0;32m✅ libavutil.framework created[0m
[0;34mℹ️  Creating libavfilter.framework...[0m
[0;32m✅ libavfilter.framework created[0m
[0;34mℹ️  Creating libswresample.framework...[0m
[0;32m✅ libswresample.framework created[0m
[0;34mℹ️  Creating libswscale.framework...[0m
[0;32m✅ libswscale.framework created[0m
[0;34mℹ️  Creating umbrella FFmpeg.framework (with ffmpeg_main)...[0m
[0;34mℹ️  Copying headers...[0m
[0;34mℹ️  Code signing FFmpeg.framework...[0m
[0;32m✅ All frameworks packaged[0m
[0;34mℹ️  Packaging .xcframework bundles...[0m
[0;32m✅ FFmpeg.xcframework (1 platform(s))[0m
[0;32m✅ libavcodec.xcframework (1 platform(s))[0m
[0;32m✅ libavformat.xcframework (1 platform(s))[0m
[0;32m✅ libavutil.xcframework (1 platform(s))[0m
[0;32m✅ libavfilter.xcframework (1 platform(s))[0m
[0;32m✅ libswresample.xcframework (1 platform(s))[0m
[0;32m✅ libswscale.xcframework (1 platform(s))[0m

============================================================
[0;32m🎉 FFmpeg 6.1.2 iOS Framework Build Complete![0m
============================================================

Umbrella: /Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/frameworks/FFmpeg.framework
-rwxr-xr-x  1 runner  staff   302K Dec  7 08:05 /Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/frameworks/FFmpeg.framework/FFmpeg

Individual frameworks:
  [0;32m✅[0m libavcodec.framework  7.6M
  [0;32m✅[0m libavformat.framework  1.8M
  [0;32m✅[0m libavutil.framework  531K
  [0;32m✅[0m libavfilter.framework  2.3M
  [0;32m✅[0m libswresample.framework  119K
  [0;32m✅[0m libswscale.framework  346K

Architecture:
/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/frameworks/FFmpeg.framework/FFmpeg: Mach-O 64-bit dynamically linked shared library arm64

[0;32m✅ ffmpeg_main symbol found[0m

============================================================
```
## ish.log（尾部 60 行）
```
Project name: ish
Project version: undefined
C compiler for the host machine: clang -arch arm64 -isysroot /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS26.5.sdk -miphoneos-version-min=14.0 (clang 23.1.6 "Homebrew clang version 23.1.6")
C linker for the host machine: clang -arch arm64 -isysroot /Applications/Xcode_26.6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS26.5.sdk -miphoneos-version-min=14.0 ld64 1267
C compiler for the build machine: cc (clang 21.0.0 "Apple clang version 21.0.0 (clang-2100.1.1.101)")
C linker for the build machine: cc ld64 1267
Build machine cpu family: aarch64
Build machine cpu: aarch64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Run-time dependency threads found: YES
Library rt found: NO
Library m found: YES
Library dl found: YES
Library sqlite3 found: YES
Program /opt/homebrew/opt/llvm/bin/clang found: YES (/opt/homebrew/opt/llvm/bin/clang)
Program ./check-cc-arm64.sh found: YES (/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/ish/vdso/arm64/./check-cc-arm64.sh)
Program tools/staticdefine.sh found: YES (/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/ish/tools/staticdefine.sh)
Library unicorn found: NO
WARNING: Found pkg-config '/usr/bin/false' but it failed when ran
Found pkg-config: NO
Found CMake: NO
Run-time dependency libarchive found: NO  (tried pkg-config, framework and cmake)
Library archive found: NO
Library archive found: YES
Program tests/e2e/e2e.bash found: YES (/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/ish/tests/e2e/e2e.bash)
Build targets in project: 8

ish undefined

  User defined options
    Cross files: /Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/ish/build-ios/ios-cross.txt
    b_ndebug   : true
    buildtype  : release
    engine     : asbestos
    guest_arch : arm64
    jit        : true
    jit_emit   : false
    kernel     : ish
    log        : 
    log_handler: nslog

Found ninja-1.13.2 at /opt/homebrew/bin/ninja
[0;34mℹ️  Building with ninja...[0m
ninja: Entering directory `/Users/runner/work/minis-mod-kit/minis-mod-kit/upstream/deps/ish/build-ios'
[1/93] Generating vdso/arm64/vdso-arm64 with a custom command
FAILED: [code=1] vdso/arm64/libvdso.so.elf 
/opt/homebrew/opt/llvm/bin/clang -target aarch64-linux-gnu -fuse-ld=lld -o vdso/arm64/libvdso.so.elf ../vdso/arm64/vdso.S ../vdso/arm64/vdso.c -nostdlib -Wl,-T,../vdso/arm64/vdso.lds -Wl,--hash-style,sysv -shared -fPIC -ffreestanding
clang: error: invalid linker name in argument '-fuse-ld=lld'
[2/93] Generating offsets with a custom command
[3/93] Compiling C object libfakefs.a.p/fs_fake-migrate.c.o
[4/93] Compiling C object libfakefs.a.p/fs_fake-rebuild.c.o
[5/93] Compiling C object libfakefs.a.p/fs_fake-db.c.o
../fs/fake-db.c:280:69: warning: unused parameter 'argc' [-Wunused-parameter]
  280 | static void sqlite_func_change_prefix(sqlite3_context *context, int argc, sqlite3_value **args) {
      |                                                                     ^
1 warning generated.
ninja: build stopped: subcommand failed.
```
## brew.log（尾部 60 行）
```
🍺  /opt/homebrew/Cellar/libb2/0.98.1: 9 files, 112.7KB
[32m==>[0m [1mInstalling [32mlibarchive[39m[0m
[34m==>[0m [1mPouring libarchive--3.8.11.arm64_tahoe.bottle.1.tar.gz[0m
🍺  /opt/homebrew/Cellar/libarchive/3.8.11: 65 files, 4.1MB
[34m==>[0m [1mPouring go--1.27.4.arm64_tahoe.bottle.tar.gz[0m
🍺  /opt/homebrew/Cellar/go/1.27.4: 15,597 files, 240.2MB
[32m==>[0m [1mCaveats[0m
[34m==>[0m [1mllvm[0m
CLANG_CONFIG_FILE_SYSTEM_DIR: /opt/homebrew/etc/clang
CLANG_CONFIG_FILE_USER_DIR:   ~/.config/clang

LLD and LLDB are now provided in separate formulae:
  brew install lld
  brew install lldb

Z3 solver support will be removed in LLVM 24 as it is unsupported upstream,
see https://github.com/llvm/llvm-project/pull/205370

Using `clang`, `clang++`, etc., requires a CLT installation at `/Library/Developer/CommandLineTools`.
If you don't want to install the CLT, you can write appropriate configuration files pointing to your
SDK at ~/.config/clang.

To use the bundled libunwind please use the following LDFLAGS:
  LDFLAGS="-L/opt/homebrew/opt/llvm/lib/unwind -lunwind"

To use the bundled libc++ please use the following LDFLAGS:
  LDFLAGS="-L/opt/homebrew/opt/llvm/lib/c++ -L/opt/homebrew/opt/llvm/lib/unwind -lunwind"
Features newer than system libc++ will require the following define to enable
(support for this may be removed in a future major LLVM release):
  CPPFLAGS="-D_LIBCPP_DISABLE_AVAILABILITY"

NOTE: You probably want to use the libunwind and libc++ provided by macOS unless you know what you're doing.

llvm is keg-only, which means it was not symlinked into /opt/homebrew,
because macOS already provides this software and installing another version in
parallel can cause all kinds of trouble.

If you need to have llvm first in your PATH, run:
  printf '%s\n' export\ PATH\=/opt/homebrew/opt/llvm/bin:\$PATH >> /Users/runner/.bash_profile

For compilers to find llvm you may need to set:
  export LDFLAGS=-L/opt/homebrew/opt/llvm/lib
  export CPPFLAGS=-I/opt/homebrew/opt/llvm/include

For cmake to find llvm you may need to set:
  export CMAKE_PREFIX_PATH=/opt/homebrew/opt/llvm
[34m==>[0m [1mlibarchive[0m
libarchive is keg-only, which means it was not symlinked into /opt/homebrew,
because macOS already provides this software and installing another version in
parallel can cause all kinds of trouble.

If you need to have libarchive first in your PATH, run:
  printf '%s\n' export\ PATH\=/opt/homebrew/opt/libarchive/bin:\$PATH >> /Users/runner/.bash_profile

For compilers to find libarchive you may need to set:
  export LDFLAGS=-L/opt/homebrew/opt/libarchive/lib
  export CPPFLAGS=-I/opt/homebrew/opt/libarchive/include

For pkgconf to find libarchive you may need to set:
  export PKG_CONFIG_PATH=/opt/homebrew/opt/libarchive/lib/pkgconfig
```
