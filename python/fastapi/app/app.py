from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def index():
    return "Hello World!"

# Para ejecutar: uvicorn fastapi_app:app --host 0.0.0.0 --port 5500