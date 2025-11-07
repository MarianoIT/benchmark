# Build stage
FROM rust:1.75-alpine AS builder

RUN apk add --no-cache musl-dev

WORKDIR /app

# Copy dependency files first for better caching
COPY app/Cargo.toml app/Cargo.lock* ./

# Create a dummy main.rs to build dependencies
RUN mkdir src && echo "fn main() {}" > src/main.rs
RUN cargo build --release
RUN rm src/main.rs

# Copy source code and build
COPY app/src ./src
RUN touch src/main.rs
RUN cargo build --release

# Runtime stage
FROM alpine:latest

RUN apk add --no-cache ca-certificates apache2-utils

WORKDIR /app

# Copy the binary from builder stage
COPY --from=builder /app/target/release/rust-benchmark /app/rust-benchmark

EXPOSE 5507

CMD ["./rust-benchmark"]