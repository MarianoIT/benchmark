FROM node:22-alpine

# Install apache bench for testing
RUN apk add --no-cache apache2-utils

WORKDIR /app

# Copy application code
COPY app/ .

EXPOSE 5514

CMD ["node", "server.js"]