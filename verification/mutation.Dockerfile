FROM rust:1.100.1-slim-bookworm@sha256:7f55bdacb9854ccd96333fc949abd7a6d8b8eff9e0e50463b4980dd2b30eba57
RUN CARGO_BUILD_JOBS=2 cargo install --locked cargo-mutants --version 27.1.0
WORKDIR /workspace
COPY Cargo.toml Cargo.lock /workspace/
COPY crates /workspace/crates
COPY src-tauri /workspace/src-tauri
COPY xtask /workspace/xtask
RUN cargo fetch --locked --target x86_64-unknown-linux-gnu
