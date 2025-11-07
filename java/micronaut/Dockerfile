# Build stage
FROM maven:3.9-eclipse-temurin-21 AS builder

WORKDIR /app

# Copy pom.xml first for dependency caching
COPY app/pom.xml ./

# Download dependencies
RUN mvn dependency:go-offline -B

# Copy source code and resources
COPY app/src/main/java/ ./src/main/java/
COPY app/src/main/resources/ ./src/main/resources/

# Build the application
RUN mvn clean package -DskipTests

# Runtime stage
FROM eclipse-temurin:21-jre

# Install Apache Bench
RUN apt-get update && apt-get install -y apache2-utils && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy the built jar
COPY --from=builder /app/target/micronaut-benchmark-1.0.0.jar ./app.jar

EXPOSE 5512

ENV MICRONAUT_SERVER_PORT=5512
ENV MICRONAUT_SERVER_HOST=0.0.0.0

CMD ["java", "-jar", "app.jar"]