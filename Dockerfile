FROM --platform=linux/amd64 ubuntu:22.04

# Toolchain (JDK, NDK, SDK, SWIG) and prebuilt PJSIP dependencies (OpenSSL, Opus, bcg729).
# PJSIP itself, and its configuration, are built by pjproject's android_framework/build_android.sh.

ARG BASEDIR=/home

# Tools: the NDK is at $DOWNLOAD_DIR/android-ndk-<version>
ENV DOWNLOAD_DIR="$BASEDIR/tools"

# Prebuilt dependencies: $BUILD_DIR/<dep>-build-output/libs/<abi>/{lib,include}
ENV BUILD_DIR="$BASEDIR/output"

WORKDIR $BASEDIR
COPY . $BASEDIR

RUN ./prepare-build-system
