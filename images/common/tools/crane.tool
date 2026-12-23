# Copyright (c) 2026 GitOps Manager, S.L.
# SPDX-License-Identifier: Apache-2.0
VERSION=$CRANE_VERSION
TYPE=tar
URL="https://github.com/google/go-containerregistry/releases/download/v${VERSION}/go-containerregistry_Linux_$(by_arch x86_64 arm64).tar.gz"
SHA256=$(by_arch "$CRANE_SHA256" "$CRANE_SHA256_ARM64")
CHECK="crane version"
LICENSE_ID=Apache-2.0
LICENSE_MEMBER=LICENSE
SOURCE=https://github.com/google/go-containerregistry
