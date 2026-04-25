from fastapi import FastAPI
from src.routes import locations, plant_categories, plants, requests, users, recommendations

app = FastAPI()

app.include_router(locations.router)
app.include_router(plant_categories.router)
app.include_router(plants.router)
app.include_router(requests.router)
app.include_router(users.router)
app.include_router(recommendations.router)
