# Copyright (c) 2026 GitOps Manager, S.L.
# SPDX-License-Identifier: Apache-2.0
# For the scripts that read values and topology files. Checked with Ubuntu's
# own python3 by its path: an image may put another python3 first on the PATH
# with a PyYAML of its own (runner-capture's capture environment).
VERSION=$PYYAML_VERSION
TYPE=apt
PACKAGES="python3-yaml=$PYYAML_DEB_VERSION"
CMD=-
CHECK="/usr/bin/python3 -c 'import yaml; print(yaml.__version__)'"
LICENSE_ID=MIT
LICENSE_FILES=/usr/share/doc/python3-yaml/copyright
SOURCE=https://github.com/yaml/pyyaml
