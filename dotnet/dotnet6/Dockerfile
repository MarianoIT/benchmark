FROM mcr.microsoft.com/dotnet/sdk:6.0-alpine as build
WORKDIR /app
COPY /app/. .
RUN dotnet restore
RUN dotnet publish -o /app/published

FROM mcr.microsoft.com/dotnet/aspnet:6.0-alpine as runtime

# Install Apache Bench
RUN apk add --no-cache apache2-utils

WORKDIR /app
COPY --from=build /app/published /app

EXPOSE 5500

ENTRYPOINT [ "dotnet", "/app/dotnet6.dll" ]