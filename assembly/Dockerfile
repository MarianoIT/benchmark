# Build stage
FROM alpine:latest AS builder

# Install build tools (GNU assembler, linker, and make)
RUN apk add --no-cache binutils make

WORKDIR /app

# Copy source files
COPY app/ .

# Assemble and link the program
RUN make

# Runtime stage
FROM alpine:latest

# No runtime dependencies needed for pure assembly binary
# Just add ca-certificates for good practice and apache2-utils for benchmarking
RUN apk add --no-cache ca-certificates apache2-utils

WORKDIR /app

# Copy the assembled binary from builder stage
COPY --from=builder /app/server /app/server

# Make sure the binary is executable
RUN chmod +x /app/server

EXPOSE 5509

CMD ["./server"]