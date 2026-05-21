from sys import version
from fastapi import FastAPI

app = FastAPI (
    title="Enterprise Ticketing API",
    version="1.0.0"
)

@app.get("/")
def root():
    return {"message": "Api running"}