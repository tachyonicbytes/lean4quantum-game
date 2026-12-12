FROM node:26-bookworm

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo git curl ca-certificates bash-completion python3 build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -l -u 33333 -G sudo -md /home/gitpod -s /bin/bash -p gitpod gitpod \
    # passwordless sudo for users in the 'sudo' group
    && sed -i.bkp -e 's/%sudo\s\+ALL=(ALL\(:ALL\)\?)\s\+ALL/%sudo ALL=NOPASSWD:ALL/g' /etc/sudoers
USER gitpod
WORKDIR /home/gitpod

SHELL ["/bin/bash", "-euxo", "pipefail", "-c"]

ENV PATH="/home/gitpod/.local/bin:/home/gitpod/.elan/bin:${PATH}"

# install elan
RUN curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh \
    | sh -s -- -y --default-toolchain none

# Install the project toolchain, independently of Mathlib.
COPY lean-toolchain /tmp/quantum-game-lean-toolchain
RUN elan toolchain install "$(cat /tmp/quantum-game-lean-toolchain)"
