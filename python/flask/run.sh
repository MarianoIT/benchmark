#!/bin/bash
docker build -t flask .

docker run --name flask-benchmark -p 5500:5500 -d flask