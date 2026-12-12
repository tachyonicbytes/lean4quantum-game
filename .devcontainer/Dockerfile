FROM node:26-bookworm

WORKDIR /

COPY ./lean-toolchain /lean-toolchain

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates git python3 build-essential \
    && rm -rf /var/lib/apt/lists/*

ENV ELAN_HOME=/usr/local/elan \
  PATH=/usr/local/elan/bin:$PATH

SHELL ["/bin/bash", "-euxo", "pipefail", "-c"]

RUN lean_version="$(cat /lean-toolchain)" && \
    curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
      | sh -s -- -y --no-modify-path --default-toolchain "$lean_version" && \
    elan --version && lean --version && lake --version
