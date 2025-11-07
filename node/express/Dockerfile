FROM node:22-alpine

# Install apache bench for testing
RUN apk add --no-cache apache2-utils

WORKDIR /app

COPY app/package*.json ./

RUN npm install --omit=dev

COPY app/ .

EXPOSE 5502

CMD ["node", "app.js"]