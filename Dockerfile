# Choose a base image with necessary tools
FROM ubuntu:24.04

RUN apt-get update && apt-get install -y curl nodejs npm git
# Install Rust
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"

# Install Solana and Anchor
RUN sh -c "$(curl -sSfL https://release.solana.com/stable/install)"
RUN cargo install --git https://github.com/coral-xyz/anchor avm --locked --force
RUN avm install latest
RUN avm use latest

# Install Node.js
RUN apt-get update && apt-get install -y nodejs npm

WORKDIR /app
