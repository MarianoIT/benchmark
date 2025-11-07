# Build stage
FROM eclipse-temurin:21-jdk-alpine AS builder

WORKDIR /app
COPY app/*.java ./

# Compile Java source
RUN javac *.java

# Runtime stage
FROM eclipse-temurin:21-jre-alpine

# Install Apache Bench
RUN apk add --no-cache apache2-utils

WORKDIR /app

# Copy compiled classes
COPY --from=builder /app/*.class ./

EXPOSE 5510

CMD ["java", "PureJavaServer"]