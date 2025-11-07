FROM python:3.13-alpine

# Install apache bench for testing
RUN apk add --no-cache apache2-utils

RUN pip install --no-cache-dir --upgrade pip

COPY app/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

WORKDIR /app

COPY app/. .

EXPOSE 5505

CMD ["python", "app.py", "runserver", "0.0.0.0:5505", "--verbosity=0"]