FROM python:3.13-alpine

# Install apache bench for testing
RUN apk add --no-cache apache2-utils

ENV PYTHONUNBUFFERED=1  

RUN pip install --no-cache-dir --upgrade pip

RUN pip install --no-cache-dir Flask

WORKDIR /app

COPY /app .

EXPOSE 5500

ENTRYPOINT ["python3"]

CMD ["app.py"]
