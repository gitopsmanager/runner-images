# Copyright (c) 2026 GitOps Manager, S.L.
# SPDX-License-Identifier: Apache-2.0
VERSION=$HELM_VERSION
TYPE=tar
URL="https://get.helm.sh/helm-v${VERSION}-linux-${ARCH}.tar.gz"
SHA256=$(by_arch "$HELM_SHA256" "$HELM_SHA256_ARM64")
MEMBER=linux-${ARCH}/helm
CHECK="helm version --short"
EXPECT="v$VERSION"
LICENSE_ID=Apache-2.0
LICENSE_MEMBER=linux-${ARCH}/LICENSE
SOURCE=https://github.com/helm/helm
