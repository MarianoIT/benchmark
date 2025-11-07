#!/bin/bash
docker build -t django .

docker run --name django-benchmark -p 5505:5505 -d django