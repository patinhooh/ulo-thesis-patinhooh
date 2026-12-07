FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive \
    HOME=/home/latex \
    PATH="/home/latex/.local/bin:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash \
        build-essential \
        ca-certificates \
        curl \
        fontconfig \
        git \
        gzip \
        make \
        python3 \
        python3-pygments \
        tar \
        unzip \
        xz-utils \
    && rm -rf /var/lib/apt/lists/*

ARG UID=1000
ARG GID=1000

RUN groupadd --gid "$GID" latex \
    && useradd --create-home --uid "$UID" --gid "$GID" --shell /bin/bash latex \
    && mkdir -p /work \
    && chown -R latex:latex /work /home/latex

USER latex
WORKDIR /work

RUN curl -fsSL https://mise.run | sh \
    && echo 'eval "$(mise activate bash)"' >> "$HOME/.bashrc"

# Copy the native Mise configuration to /work.
# It will be hidden by the project mount at runtime.
COPY --chown=latex:latex mise.native.toml ./
ENV MISE_ENV=native

RUN mise trust mise.native.toml \
    && mise install  \
    && mise run setup

