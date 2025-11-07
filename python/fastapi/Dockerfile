FROM python:3.13-alpine

# Install apache bench for testing
RUN apk add --no-cache apache2-utils

ENV PYTHONUNBUFFERED=1  

RUN pip install --no-cache-dir --upgrade pip

RUN pip install --no-cache-dir fastapi uvicorn

WORKDIR /app

COPY /app .

EXPOSE 5504

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "5504", "--access-log", "--log-level", "error"]
