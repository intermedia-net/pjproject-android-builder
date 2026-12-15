# PJSIP Android Builder

Docker image with the toolchain and prebuilt dependencies needed to build PJSIP for Android: `ghcr.io/intermedia-net/pjproject-android-builder`.

The image does **not** build or configure PJSIP. `config_site.h`, the configure flags, the ABIs and the build script all live in pjproject, in [`android_framework/`](https://github.com/intermedia-net/pjproject/tree/release/im-2.14.1/android_framework). pjproject's `android-release.yml` runs `android_framework/build_android.sh` inside this image.

## What the image provides

| Component | Version | Location |
|---|---|---|
| JDK | OpenJDK 17 | system |
| Android NDK | r28c | `$DOWNLOAD_DIR/android-ndk-r28c` |
| Android SDK | cmd tools 7302050, platform 28, build-tools 33.0.2 | `$DOWNLOAD_DIR/android-sdk-linux` |
| SWIG | 4.2.1 | `/usr/local/bin/swig` |
| OpenSSL | 3.1.2 | `$BUILD_DIR/openssl-build-output/libs/<abi>` |
| Opus | 1.6.1 | `$BUILD_DIR/opus-build-output/libs/<abi>` |
| bcg729 | 1.1.1 | `$BUILD_DIR/bcg729-build-output/libs/<abi>` |

- `DOWNLOAD_DIR=/home/tools` and `BUILD_DIR=/home/output`.
- Each dependency directory contains `lib/` (static `.a`) and `include/`.
- The ABIs are `armeabi-v7a x86 arm64-v8a x86_64` at API 28 (`TARGET_ARCHS` and `TARGET_ANDROID_API` in `config.conf`). The ABIs pjproject builds must be a subset of these.

## Changing a version

Edit `config.conf` (and `Opus-Android.mk` for Opus build flags). `prepare-build-system` runs during `docker build`. It downloads and builds everything, and fails if any download or dependency build fails.

To build the image locally (slow on Apple Silicon, since everything runs under amd64 emulation):

```sh
docker build --platform linux/amd64 -t pjproject-android-builder:local .
```

## Published tags

`.github/workflows/main.yml` builds and pushes the image:

- push to `master` → `:master`
- git tag `vX.Y.Z` → `:X.Y.Z`

Prefer pinning a version tag from pjproject over `:master`.

## License

```text
Copyright (C) 2015-2022 VoiSmart Srl

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```
