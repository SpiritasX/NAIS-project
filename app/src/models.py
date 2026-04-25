from pydantic import BaseModel
from enum import Enum

class TimestampStr(BaseModel):
    timestamp: str

class SearchQuery(BaseModel):
    query: str | None = None
    min_price: int | None = None
    max_price: int | None = None
    cat_id: int | None = None
    timestamp: str

class Plant(BaseModel):
    id: int
    name: str

class PlantCategory(BaseModel):
    id: int
    name: str

class Location(BaseModel):
    id: int
    name: str
    lat: float
    lng: float

class Transaction(BaseModel):
    purchase_id: int
    timestamp: str

class PlantItem(BaseModel):
    plant_id: int
    quantity: int | None = None

class RequestCreate(BaseModel):
    id: int
    user_id: int
    timestamp: str
    plant_items: list[PlantItem]

class RequestCounter(BaseModel):
    req_id: int
    timestamp: str
    req_worker_note: str
    plant_items: list[PlantItem]

class RequestStatus(str, Enum):
    PENDING = "pending"
    COUNTERED = "countered"
    ACCEPTED = "accepted"
    REJECTED = "rejected"
    COMPLETED = "completed"
