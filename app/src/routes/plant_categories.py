from fastapi import APIRouter, HTTPException
from src.db import driver, run_query
from src.models import PlantCategory

router = APIRouter(prefix="/plantCategories")

# CREATE (:PlantCategory {cat_id: 1,  name: 'Succulents'});
@router.post("/")
def create_plant_category(cat: PlantCategory):
    _, summary = run_query(
        "CREATE (:PlantCategory {cat_id: $id, name: $name})",
        id=cat.id,
        name=cat.name
    )

    if summary.counters.nodes_created == 0 and summary.counters.relationships_created == 0:
        raise HTTPException(status_code=400, detail="Nothing created")
    return {"status": "created"}

@router.delete("/{cat_id}")
def delete_plant_category(cat_id: int):
    _, summary = run_query(
        """
            MATCH (pc:PlantCategory {cat_id: $id})
            DETACH DELETE pc
        """,
        id=cat_id
    )

    if summary.counters.nodes_deleted == 0 and summary.counters.relationships_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}
