# Use Python 3.11 slim image as base
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install uv for package management
RUN curl -LsSf https://github.com/astral-sh/uv/releases/download/0.1.3/uv-x86_64-unknown-linux-gnu.tar.zst | tar -xJf - -C /usr/local/bin --strip-components 1

# Install the specify CLI tool from source
RUN uv tool install specify-cli --from git+https://github.com/github/spec-kit.git

# Create a non-root user for security
RUN useradd --create-home --shell /bin/bash specify
USER specify
WORKDIR /home/specify

# Make sure the specify command is in PATH
ENV PATH="/home/specify/.local/bin:$PATH"

# Default command - show help if no arguments provided
CMD ["specify", "--help"]
