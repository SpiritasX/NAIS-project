from fastapi import FastAPI
from src.routes import test

app = FastAPI()

app.include_router(test.router)
# app.include_router(recommendations.router)