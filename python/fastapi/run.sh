#!/bin/bash
docker build -t fastapi .

docker run --name fastapi-benchmark -p 5504:5504 -d fastapi