# Copyright (c) 2026 GitOps Manager, S.L.
# SPDX-License-Identifier: Apache-2.0
# runner: every workflow, on AWS, Azure and Google Cloud, on one image: long
# ones (cluster creates, Helm installs) and short GUI commands (AddHock), on
# CodeBuild, Container Apps jobs or ARC. All three clouds' CLIs are in it, so
# one image, one digest, serves every runner.
#
# Built by .github/workflows/build-runner-images.yml with images/ as the
# build context; images/README.md says what each image is for and how to
# bump it.
#
# Base: the official GitHub Actions runner image, by tag and digest. A fork's
# own images share it, so there is one toolchain to keep current. CodeBuild-hosted
# GitHub runners bring their own runner agent and ignore the one in here;
# Container Apps jobs use it. Either way it's Ubuntu 24.04 and the same
# non-root user (runner, uid 1001).
#
# The build gives the base as BASE (ghcr.io/actions/actions-runner:<version>@
# sha256:<digest>): each run picks the newest runner release at least two weeks
# old, so nothing here changes when the base moves. There is no default on
# purpose: a build that isn't given one stops, rather than use an old base.
# The image records the one it got in its base.name label.
ARG BASE
FROM ${BASE} AS image

# The source label links the GHCR package to this repo, which is what lets the
# workflow's GITHUB_TOKEN push to it and prune old versions.
ARG BASE
LABEL org.opencontainers.image.base.name="${BASE}" \
      org.opencontainers.image.source="https://github.com/gitopsmanager/runner-images" \
      org.opencontainers.image.description="GitOps Manager runner: AWS, Azure and Google Cloud"

# Root only to install, system-wide. The scripts, recipes and lists are
# bind-mounted rather than copied, so no layer keeps them. The tools are
# listed in tools (and a fork's tools.local); each is a recipe in
# common/tools/ or local/tools/, pinned in versions.env.
USER root
RUN --mount=type=bind,source=common,target=/tmp/gom-common \
    --mount=type=bind,source=local,target=/tmp/gom-local \
    --mount=type=bind,source=runner,target=/tmp/gom-image \
    bash /tmp/gom-common/install-tools.sh --local /tmp/gom-local \
      --list /tmp/gom-image/tools --list-if-present /tmp/gom-image/tools.local
# No prompts and no update checks: the Google Cloud SDK is pinned, and nothing
# here is interactive.
ENV CLOUDSDK_CORE_DISABLE_PROMPTS=1 \
    CLOUDSDK_COMPONENT_MANAGER_DISABLE_UPDATE_CHECK=true
USER runner

# The smoke test, inside the build: every tool answers its recipe's check,
# as the runner user. Any builder runs it, a remote BuildKit included, so a
# broken image never builds anywhere.
FROM image AS test
RUN --mount=type=bind,source=common,target=/tmp/gom-common \
    bash /tmp/gom-common/smoke-test.sh

# The image itself. Copying a file from the test stage (the same file the
# image already has) makes the test a step of every build, even one that
# builds only the default target.
FROM image
COPY --from=test /usr/local/share/gom/tools.txt /usr/local/share/gom/tools.txt
