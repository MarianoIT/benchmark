# Multi-stage AOT build for maximum performance
FROM mcr.microsoft.com/dotnet/sdk:9.0-alpine AS build
WORKDIR /src

# Install dependencies for AOT compilation
RUN apk add --no-cache clang gcc lld musl-dev

# Copy project file and restore dependencies
COPY dotnet9-aot.csproj .
RUN dotnet restore -r linux-musl-x64

# Copy source code
COPY . .

# Build and publish with AOT
RUN dotnet publish -c Release -r linux-musl-x64 \
    --self-contained true \
    -o /app/publish \
    /p:PublishAot=true \
    /p:StripSymbols=true

# Runtime stage - ultra-minimal Alpine
FROM mcr.microsoft.com/dotnet/runtime-deps:9.0-alpine AS final
WORKDIR /app

# Install minimal runtime dependencies and Apache Bench
RUN apk --no-cache add ca-certificates apache2-utils

# Copy AOT-compiled binary
COPY --from=build /app/publish .

# Create non-root user
RUN adduser -D -g '' appuser && chown -R appuser /app
USER appuser

EXPOSE 5521

# Run the AOT-compiled executable
ENTRYPOINT ["./dotnet9-aot"]