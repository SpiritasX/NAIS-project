from fastapi import APIRouter, HTTPException
from src.db import driver, run_query
from src.models import Location

router = APIRouter(prefix="/locations")

# CREATE (:Location {location_id: 1, name: 'Belgrade Centar',   lat: 44.8176, lng: 20.4569});
@router.post("/")
def create_location(loc: Location):
    _, summary = run_query(
        "CREATE (:Location {location_id: $id, name: $name, lat: $lat, lng: $lng})",
        id=loc.id,
        name=loc.name,
        lat=loc.lat,
        lng=loc.lng
    )

    if summary.counters.nodes_created == 0 and summary.counters.relationships_created == 0:
        raise HTTPException(status_code=400, detail="Nothing created")
    return {"status": "created"}

@router.delete("/{location_id}")
def delete_location(location_id: int):
    _, summary = run_query(
        """
            MATCH (l:Location {location_id: $id})
            DETACH DELETE l
        """,
        id=location_id
    )

    if summary.counters.nodes_deleted == 0 and summary.counters.relationships_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}