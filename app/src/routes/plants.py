from fastapi import APIRouter, HTTPException
from src.db import driver, run_query
from src.models import Plant

router = APIRouter(prefix="/plants")

# CREATE (:Plant {plant_id: 1,  name: 'Aloe Vera'});
@router.post("/")
def create_plant(plant: Plant):
    _, summary = run_query(
        "CREATE (:Plant {plant_id: $id, name: $name})",
        id=plant.id,
        name=plant.name
    )

    if summary.counters.nodes_created == 0 and summary.counters.relationships_created == 0:
        raise HTTPException(status_code=400, detail="Nothing created")
    return {"status": "created"}

@router.delete("/{plant_id}")
def delete_plant(plant_id: int):
    _, summary = run_query(
        """
            MATCH (p:Plant {plant_id: $id})
            DETACH DELETE p
        """,
        id=plant_id
    )

    if summary.counters.nodes_deleted == 0 and summary.counters.relationships_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}

# MATCH (p:Plant {plant_id: 1}),  (c:PlantCategory {cat_id: 1})  CREATE (p)-[:BELONGS_TO]->(c);
@router.post("/{plant_id}/belongsTo/{cat_id}")
def plant_belongs_to_category(plant_id: int, cat_id: int):
    results, summary = run_query(
        """
            MATCH (p:Plant {plant_id: $plant_id})
            MATCH (c:PlantCategory {cat_id: $cat_id})
            MERGE (p)-[r:BELONGS_TO]->(c)
            RETURN r
        """,
        plant_id=plant_id,
        cat_id=cat_id
    )

    if not results:
        raise HTTPException(status_code=404, detail="Plant or category not found")

    if summary.counters.relationships_created == 0:
        return {"status": "already_exists"}
    return {"status": "created"}

@router.delete("/{plant_id}/unbelongsTo/{cat_id}")
def plant_unbelongs_to_category(plant_id: int, cat_id: int):
    _, summary = run_query(
        """
            MATCH (p:Plant {plant_id: $plant_id})-[b:BELONGS_TO]->(c:PlantCategory {cat_id: $cat_id})
            DELETE b
        """,
        plant_id=plant_id,
        cat_id=cat_id
    )

    if summary.counters.nodes_deleted == 0 and summary.counters.relationships_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}

# MATCH (p:Plant {plant_id: 1}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
@router.post("/{plant_id}/availableIn/{location_id}")
def plant_available_in_location(plant_id: int, location_id: int):
    records, summary = run_query(
        """
            MATCH (p:Plant {plant_id: $plant_id})
            MATCH (l:Location {location_id: $location_id})
            MERGE (p)-[a:AVAILABLE_IN]->(l)
            ON CREATE SET a.in_stock = true
            RETURN p, l, a
        """,
        plant_id=plant_id,
        location_id=location_id
    )

    if not records:
            raise HTTPException(status_code=404, detail="Plant or location not found")

    if summary.counters.relationships_created == 0:
        return {"status": "already_exists"}
    return {"status": "created"}

@router.delete("/{plant_id}/unavailableIn/{location_id}")
def plant_unavailable_in_location(plant_id: int, location_id: int):
    _, summary = run_query(
        """
            MATCH (:Plant {plant_id: $plant_id})-[a:AVAILABLE_IN]->(:Location {location_id: $location_id})
            SET a.in_stock = false
        """,
        plant_id=plant_id,
        location_id=location_id
    )

    if summary.counters.properties_set == 0:
        raise HTTPException(status_code=404, detail="Nothing updated")
    return {"status": "updated"}
