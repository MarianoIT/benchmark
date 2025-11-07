#!/bin/bash
docker build -t go .

docker run --name go-benchmark -p 5503:5503 -d go