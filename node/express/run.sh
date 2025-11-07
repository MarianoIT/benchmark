#!/bin/bash
docker build -t expressjs .

docker run --name expressjs-benchmark -p 5502:5502 -d expressjs