from fastapi import APIRouter, HTTPException
from src.db import driver, run_query
from src.models import SearchQuery, TimestampStr

router = APIRouter(prefix="/users")

@router.post("/")
def create_user(user_id: int):
    _, summary = run_query(
        "CREATE (:User {user_id: $id})",
        id=user_id
    )

    if summary.counters.nodes_created == 0 and summary.counters.relationships_created == 0:
        raise HTTPException(status_code=400, detail="Nothing created")
    return {"status": "created"}

@router.delete("/{user_id}")
def delete_user(user_id: int):
    _, summary = run_query(
        "MATCH (u:User {user_id: $id}) DETACH DELETE u",
        id=user_id
    )

    if summary.counters.nodes_deleted == 0 and summary.counters.relationships_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}

@router.post("/{user_id}/plants/{plant_id}/like")
def user_liked_plant(user_id: int, plant_id: int, body: TimestampStr):
    records, summary = run_query(
        """
            MATCH (u:User {user_id: $user_id})
            MATCH (p:Plant {plant_id: $plant_id})
            MERGE (u)-[l:LIKED]->(p)
            ON CREATE SET l.timestamp = datetime($timestamp)
            RETURN u, p
        """,
        user_id=user_id,
        plant_id=plant_id,
        timestamp=body.timestamp
    )

    if not records:
        raise HTTPException(status_code=404, detail="User or plant not found")

    if summary.counters.relationships_created > 0:
        return {"status": "created"}
    else:
        return {"status": "already_exists"}

@router.delete("/{user_id}/plants/{plant_id}/like")
def user_unliked_plant(user_id: int, plant_id: int):
    _, summary = run_query(
        """
            MATCH (:User {user_id: $user_id})-[l:LIKED]->(:Plant {plant_id: $plant_id})
            DELETE l
        """,
        user_id=user_id,
        plant_id=plant_id
    )

    if summary.counters.nodes_deleted == 0 and summary.counters.relationships_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}

@router.post("/{user_id}/plants/{plant_id}/view")
def user_viewed_plant(user_id: int, plant_id: int, body: TimestampStr):
    records, summary = run_query(
        """
            MATCH (u:User {user_id: $user_id})
            MATCH (p:Plant {plant_id: $plant_id})
            MERGE (u)-[v:VIEWED]->(p)
            ON CREATE SET
                v.view_count = 1,
                v.first_viewed_at = datetime($timestamp),
                v.last_viewed_at = datetime($timestamp)
            ON MATCH SET
                v.view_count = v.view_count + 1,
                v.last_viewed_at = datetime($timestamp)
            RETURN u, p
        """,
        user_id=user_id,
        plant_id=plant_id,
        timestamp=body.timestamp
    )

    if not records:
        raise HTTPException(status_code=404, detail="User or plant not found")
    return {"status": "updated"}

@router.post("/{user_id}/categories/{cat_id}/like")
def user_liked_cat(user_id: int, cat_id: int, body: TimestampStr):
    records, summary = run_query(
        """
            MATCH (u:User {user_id: $user_id})
            MATCH (pc:PlantCategory {cat_id: $cat_id})
            MERGE (u)-[l:LIKED]->(pc)
            ON CREATE SET l.timestamp = datetime($timestamp)
            RETURN u, pc
        """,
        user_id=user_id,
        cat_id=cat_id,
        timestamp=body.timestamp
    )

    if not records:
        raise HTTPException(status_code=404, detail="User or plant category not found")

    if summary.counters.nodes_created == 0 and summary.counters.relationships_created == 0:
        raise HTTPException(status_code=400, detail="Nothing created")
    return {"status": "created"}

@router.delete("/{user_id}/categories/{cat_id}/like")
def user_unliked_cat(user_id: int, cat_id: int):
    _, summary = run_query(
        """
            MATCH (:User {user_id: $user_id})-[l:LIKED]->(:PlantCategory {cat_id: $cat_id})
            DELETE l
        """,
        user_id=user_id,
        cat_id=cat_id
    )

    if summary.counters.nodes_deleted == 0 and summary.counters.relationships_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}

@router.post("/{user_id}/search")
def user_searched(user_id: int, search: SearchQuery):
    records, summary = run_query(
        """
            MATCH (u:User {user_id: $user_id})
            CREATE (u)-[:SEARCHED]->(:Search {
                query: $search_query,
                min_price: $min_price,
                max_price: $max_price,
                category_filter: $cat_id,
                timestamp: datetime($timestamp)
            })
            RETURN u
        """,
        user_id=user_id,
        search_query=search.query,
        min_price=search.min_price,
        max_price=search.max_price,
        cat_id=search.cat_id,
        timestamp=search.timestamp
    )

    if not records:
        raise HTTPException(status_code=404, detail="User not found")

    if summary.counters.nodes_created == 0 and summary.counters.relationships_created == 0:
        raise HTTPException(status_code=400, detail="Nothing created")
    return {"status": "created"}
