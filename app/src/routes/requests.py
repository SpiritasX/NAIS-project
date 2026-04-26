from fastapi import APIRouter, HTTPException
from src.db import driver, run_query
from src.models import RequestCreate, RequestCounter, Transaction, RequestStatus

router = APIRouter(prefix="/requests")

# Status: pending, countered, accepted, rejected, completed

# CREATE (r5:Request {req_id: 5, req_timestamp: datetime('2026-03-28T16:00:00'), status: 'pending', req_worker_note: 'Venus Flytrap currently out of stock. Suggesting Pitcher Plant as an alternative.'});
# MATCH (u:User {user_id: 5}),  (r:Request {req_id: 5}) CREATE (u)-[:MAKES]->(r);
# MATCH (r:Request {req_id: 5}), (p:Plant {plant_id: 18}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);
@router.post("/")
def create_request(req: RequestCreate):
    records, summary = run_query(
        """
            MATCH (u:User {user_id: $user_id})
            CREATE (r:Request {req_id: $id, req_timestamp: datetime($timestamp), status: 'pending'})
            MERGE (u)-[:MAKES]->(r)
            WITH u, r
            UNWIND $plant_items AS item
            MATCH (p:Plant {plant_id: item.plant_id})
            MERGE (r)-[c:CONTAINS]->(p)
            ON CREATE SET c.quantity = item.quantity
            RETURN u, p
        """,
        user_id=req.user_id,
        id=req.id,
        timestamp=req.timestamp,
        plant_items=[item.dict() for item in req.plant_items]
    )

    if not records:
        raise HTTPException(status_code=404, detail="User or plant not found")

    if summary.counters.nodes_created == 0 and summary.counters.relationships_created == 0:
        raise HTTPException(status_code=400, detail="Nothing created")
    return {"status": "created"}

@router.delete("/{req_id}")
def delete_request(req_id: int):
    _, summary = run_query(
        """
            MATCH (r:Request {req_id: $id})
            DETACH DELETE r
        """,
        id=req_id
    )

    if summary.counters.nodes_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}

@router.patch("/{req_id}/status")
def update_status(req_id: int, status: RequestStatus):
    records, summary = run_query(
        """
            MATCH (r:Request {req_id: $id})
            SET r.status = $status
            RETURN r
        """,
        id=req_id,
        status=status
    )

    if not records:
        raise HTTPException(status_code=404, detail="Request not found")

    if summary.counters.properties_set == 0:
        raise HTTPException(status_code=404, detail="Nothing updated")
    return {"status": "updated"}

@router.post("/{req_id}/counter")
def counter_offer(counter: RequestCounter):
    records, summary = run_query(
        """
            MATCH (r:Request {req_id: $req_id})
            SET r.req_worker_note = $note,
                r.req_timestamp = datetime($timestamp),
                r.status = 'countered'

            WITH r
            MATCH (r)-[c:CONTAINS]->()
            DELETE c

            WITH r
            UNWIND $plant_items AS item
            MATCH (p:Plant {plant_id: item.plant_id})
            CREATE (r)-[:CONTAINS {quantity: item.quantity}]->(p)
            RETURN r, p
        """,
        req_id=counter.req_id,
        note=counter.req_worker_note,
        timestamp=counter.timestamp,
        plant_items=[item.dict() for item in counter.plant_items]
    )

    if not records:
        raise HTTPException(status_code=404, detail="Request or plant not found")

    if summary.counters.properties_set == 0:
        raise HTTPException(404, "Request not found")
    return {"status": "updated"}

# CREATE (:Transaction {purchase_id: 1,  timestamp: datetime('2026-03-21T11:00:00')});
# MATCH (t:Transaction {purchase_id: 1}),  (r:Request {req_id: 1})  CREATE (t)-[:FULFILLS]->(r);
@router.post("/{req_id}/transaction")
def create_transaction(req_id: int, transaction: Transaction):
    records, summary = run_query(
        """
            MATCH (r:Request {req_id: $req_id})
            CREATE (t:Transaction {purchase_id: $purchase_id})
            ON CREATE SET t.timestamp = datetime($timestamp)
            MERGE (t)-[:FULFILLS]->(r)
            RETURN r
        """,
        req_id=req_id,
        purchase_id=transaction.purchase_id,
        timestamp=transaction.timestamp
    )

    if not records:
        raise HTTPException(status_code=404, detail="Request not found")

    if summary.counters.relationships_created > 0:
        return {"status": "created"}
    else:
        return {"status": "already_exists"}

@router.delete("/transaction/{purchase_id}")
def delete_transaction(purchase_id: int):
    _, summary = run_query(
        """
            MATCH (t:Transaction {purchase_id: $purchase_id})
            DETACH DELETE t
        """,
        purchase_id=purchase_id
    )

    if summary.counters.nodes_deleted == 0:
        raise HTTPException(status_code=404, detail="Not found")
    return {"status": "deleted"}