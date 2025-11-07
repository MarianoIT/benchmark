# Build stage
FROM alpine:latest AS builder

# Install build dependencies
RUN apk add --no-cache gcc musl-dev make

WORKDIR /app

# Copy source files
COPY app/ .

# Compile the application
RUN make

# Runtime stage
FROM alpine:latest

# Install runtime dependencies if needed (none for this simple app)
RUN apk add --no-cache \
    libgcc \
    ca-certificates \
    apache2-utils

WORKDIR /app

# Copy the compiled binary from builder stage
COPY --from=builder /app/server /app/server

# Make sure the binary is executable
RUN chmod +x /app/server

EXPOSE 5508

CMD ["./server"]