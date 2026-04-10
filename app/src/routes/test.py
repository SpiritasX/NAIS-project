from fastapi import APIRouter
from src.db import driver

router = APIRouter(prefix="/test")

@router.get("/hello")
def hello_world():
    return "Hello, World!"
