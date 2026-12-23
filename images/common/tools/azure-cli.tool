# Copyright (c) 2026 GitOps Manager, S.L.
# SPDX-License-Identifier: Apache-2.0
# From the repo pool by exact version (see versions.env).
VERSION=$AZURE_CLI_VERSION
TYPE=deb
URL="https://packages.microsoft.com/repos/azure-cli/pool/main/a/azure-cli/azure-cli_${AZURE_CLI_DEB_VERSION}_${ARCH}.deb"
SHA256=$(by_arch "$AZURE_CLI_SHA256" "$AZURE_CLI_SHA256_ARM64")
CMD=az
CHECK="az version --output tsv"
LICENSE_ID=MIT
LICENSE_FILES=/usr/share/doc/azure-cli/copyright
SOURCE=https://github.com/Azure/azure-cli
