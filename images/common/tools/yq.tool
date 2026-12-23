# Copyright (c) 2026 GitOps Manager, S.L.
# SPDX-License-Identifier: Apache-2.0
VERSION=$YQ_VERSION
TYPE=bin
URL="https://github.com/mikefarah/yq/releases/download/v${VERSION}/yq_linux_${ARCH}"
SHA256=$(by_arch "$YQ_SHA256" "$YQ_SHA256_ARM64")
EXPECT="v$VERSION"
LICENSE_ID=MIT
LICENSE_URL="https://raw.githubusercontent.com/mikefarah/yq/v${VERSION}/LICENSE"
LICENSE_SHA256=$YQ_LICENSE_SHA256
SOURCE=https://github.com/mikefarah/yq
