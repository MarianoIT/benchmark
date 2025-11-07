FROM golang:alpine 

# Install apache bench for testing
RUN apk add --no-cache apache2-utils

WORKDIR /app

ADD app/*.mod /app/
ADD app/*.go /app/

RUN go build -o main . 

ENTRYPOINT ["/app/main"]