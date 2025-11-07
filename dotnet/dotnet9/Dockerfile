# Build stage
FROM mcr.microsoft.com/dotnet/sdk:9.0-alpine AS build
WORKDIR /src

# Copy project file and restore dependencies
COPY dotnet9.csproj .
RUN dotnet restore

# Copy source code and build
COPY . .
RUN dotnet build -c Release -o /app/build

# Publish stage
FROM build AS publish
RUN dotnet publish -c Release -o /app/publish /p:UseAppHost=false

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:9.0-alpine AS final
WORKDIR /app

# Install CA certificates for HTTPS and Apache Bench
RUN apk --no-cache add ca-certificates apache2-utils

# Copy published app
COPY --from=publish /app/publish .

# Create non-root user
RUN adduser -D -g '' appuser && chown -R appuser /app
USER appuser

EXPOSE 5520

ENTRYPOINT ["dotnet", "dotnet9.dll"]