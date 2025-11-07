# Build stage
FROM node:22-alpine AS builder

WORKDIR /app

# Copy package files
COPY app/package*.json ./

# Install all dependencies (including dev dependencies)
RUN npm install

# Copy source code
COPY app/src ./src
COPY app/tsconfig.json ./
COPY app/nest-cli.json ./

# Build the application
RUN npm run build

# Production stage
FROM node:22-alpine

# Install apache bench for testing
RUN apk add --no-cache apache2-utils

WORKDIR /app

# Copy package files
COPY app/package*.json ./

# Install only production dependencies
RUN npm install --omit=dev && npm cache clean --force

# Copy built application from builder stage
COPY --from=builder /app/dist ./dist

EXPOSE 5515

CMD ["node", "dist/main.js"]