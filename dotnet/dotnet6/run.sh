#!/bin/bash
docker build -t net6 .

docker run --name net6-benchmark -p 5501:80 -d net6