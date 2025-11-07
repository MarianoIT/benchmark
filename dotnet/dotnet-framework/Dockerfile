# Use the official .NET Framework SDK image for building
FROM mcr.microsoft.com/dotnet/framework/sdk:4.8-windowsservercore-ltsc2019 AS builder
WORKDIR /src

# Copy project files
COPY *.csproj .
COPY packages.config .

# Restore NuGet packages
RUN nuget restore

# Copy source code and build
COPY . .
RUN msbuild DotNetFrameworkApi.csproj /p:Configuration=Release /p:Platform="Any CPU" /p:OutputPath=C:\app\

# Runtime stage
FROM mcr.microsoft.com/dotnet/framework/aspnet:4.8-windowsservercore-ltsc2019 AS runtime
WORKDIR /inetpub/wwwroot

# Copy published application
COPY --from=builder C:/app/ ./

# Configure IIS to listen on port 5522
RUN powershell -Command \
    Import-Module WebAdministration; \
    Remove-Website -Name 'Default Web Site'; \
    New-Website -Name 'DotNetFrameworkApi' -Port 5522 -PhysicalPath 'C:\inetpub\wwwroot'

EXPOSE 5522

# Start IIS
CMD ["C:\\ServiceMonitor.exe", "w3svc"]