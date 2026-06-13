# ==========================================
# 1. BASE OPERATING SYSTEM
# ==========================================
# Pinning the exact stable LTS version for predictability 
FROM ubuntu:22.04

# ==========================================
# 2. ENVIRONMENT CONFIGURATIONS
# ==========================================
# Tells apt-get to suppress interactive prompts/dialogues during installation
ENV DEBIAN_FRONTEND=noninteractive \
    # Set system locale to universal UTF-8 coding
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    # Optimizes Python performance inside the container
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    NPM_CONFIG_PREFIX=/root/.npm-global \
    PATH=/root/.local/bin:/root/.npm-global/bin:$PATH

# ==========================================
# 3. CORE & CUSTOM PACKAGE DEPENDENCIES
# ==========================================
# Grouping commands into a single RUN layer saves massive amounts of disk space.
# Use standard alphabetical order so you can easily scan/manage your custom tool list.
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    g++ \
    gcc \
    make \
    pkg-config \
    # --- Python 3.14 Ecosystem ---
    python3 \
    python3-dev \
    python3-pip \
    python3-venv \
    # --- Core OS & Network Core ---
    ca-certificates \
    curl \
    dnsutils \
    git \
    nodejs \
    npm \
    gnupg \
    iputils-ping \
    procps \
    sudo \
    wget \
    # --- Data & LLM Data Engineering ---
    jq \
    libffi-dev \
    libssl-dev \
    tmux \
    unzip \
    vim \
    zip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install Anthropic's Claude Code globally inside the container
RUN mkdir -p /root/.npm-global/bin

RUN curl -fsSL https://claude.ai/install.sh | bash

# RUN npm install -g @anthropic-ai/claude-code

# ==========================================
# 4. ENVIRONMENT WORKSPACE SETTINGS
# ==========================================
# Establish a default working directory inside the container
WORKDIR /workspace

# By default, start with a clean Bash login shell
CMD ["/bin/bash"]

