# Copyright (c) 2026 GitOps Manager, S.L.
# SPDX-License-Identifier: Apache-2.0
VERSION=$KUBELOGIN_VERSION
TYPE=zip
URL="https://github.com/Azure/kubelogin/releases/download/v${VERSION}/kubelogin-linux-${ARCH}.zip"
SHA256=$(by_arch "$KUBELOGIN_SHA256" "$KUBELOGIN_SHA256_ARM64")
MEMBER=bin/linux_${ARCH}/kubelogin
EXPECT="v$VERSION"
LICENSE_ID=MIT
LICENSE_URL="https://raw.githubusercontent.com/Azure/kubelogin/v${VERSION}/LICENSE"
LICENSE_SHA256=$KUBELOGIN_LICENSE_SHA256
SOURCE=https://github.com/Azure/kubelogin
