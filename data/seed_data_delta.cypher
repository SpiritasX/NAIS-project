// ============================================================
//  SEED DATA DELTA
//  Apply this on top of the existing seed_data.cypher
//
//  Changes:
//    - Remove: ADDED_TO_CART edges
//    - Remove: PURCHASED edges
//    - Remove: User→Location LIKED edges
//    - Update: AVAILABLE_IN edges — add in_stock property
//    - Add: Request nodes + MAKES + CONTAINS relationships
//    - Add: Transaction nodes + FULFILLS relationships
// ============================================================


// ----------------------------------------------------------
//  REMOVE — ADDED_TO_CART
// ----------------------------------------------------------
MATCH ()-[r:ADDED_TO_CART]->() DELETE r;


// ----------------------------------------------------------
//  REMOVE — PURCHASED
// ----------------------------------------------------------
MATCH ()-[r:PURCHASED]->() DELETE r;


// ----------------------------------------------------------
//  REMOVE — User→Location LIKED
// ----------------------------------------------------------
MATCH ()-[r:LIKED]->(l:Location) DELETE r;


// ----------------------------------------------------------
//  UPDATE — AVAILABLE_IN: add in_stock flag
//  Most plants are in stock; a few deliberately set to false
//  to make availability queries interesting.
// ----------------------------------------------------------
MATCH ()-[r:AVAILABLE_IN]->() SET r.in_stock = true;

MATCH (p:Plant {plant_id: 6}),  (l:Location {location_id: 2}) MATCH (p)-[r:AVAILABLE_IN]->(l) SET r.in_stock = false;
MATCH (p:Plant {plant_id: 18}), (l:Location {location_id: 3}) MATCH (p)-[r:AVAILABLE_IN]->(l) SET r.in_stock = false;
MATCH (p:Plant {plant_id: 24}), (l:Location {location_id: 1}) MATCH (p)-[r:AVAILABLE_IN]->(l) SET r.in_stock = false;
MATCH (p:Plant {plant_id: 33}), (l:Location {location_id: 1}) MATCH (p)-[r:AVAILABLE_IN]->(l) SET r.in_stock = false;
MATCH (p:Plant {plant_id: 11}), (l:Location {location_id: 8}) MATCH (p)-[r:AVAILABLE_IN]->(l) SET r.in_stock = false;


// ----------------------------------------------------------
//  ADD — Requests + MAKES + CONTAINS
//
//  Statuses: pending | countered | accepted | rejected | completed
//  completed = a Transaction exists that FULFILLS this request
//  countered = worker suggested different plants/quantities;
//              req_worker_note explains the change
// ----------------------------------------------------------

// --- User 1: wants Monstera + Snake Plant → completed ---
CREATE (r1:Request {req_id: 1, req_timestamp: datetime('2026-03-20T10:00:00'), status: 'completed'});
MATCH (u:User {user_id: 1}),  (r:Request {req_id: 1}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 1}), (p:Plant {plant_id: 2})  CREATE (r)-[:CONTAINS {quantity: 1}]->(p);
MATCH (r:Request {req_id: 1}), (p:Plant {plant_id: 5})  CREATE (r)-[:CONTAINS {quantity: 2}]->(p);

// --- User 2: wants Rosemary + Basil + Mint → completed ---
CREATE (r2:Request {req_id: 2, req_timestamp: datetime('2026-03-14T08:30:00'), status: 'completed'});
MATCH (u:User {user_id: 2}),  (r:Request {req_id: 2}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 2}), (p:Plant {plant_id: 11}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);
MATCH (r:Request {req_id: 2}), (p:Plant {plant_id: 3})  CREATE (r)-[:CONTAINS {quantity: 2}]->(p);
MATCH (r:Request {req_id: 2}), (p:Plant {plant_id: 7})  CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 3: wants 3x Echeveria → completed ---
CREATE (r3:Request {req_id: 3, req_timestamp: datetime('2026-02-28T13:00:00'), status: 'completed'});
MATCH (u:User {user_id: 3}),  (r:Request {req_id: 3}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 3}), (p:Plant {plant_id: 29}) CREATE (r)-[:CONTAINS {quantity: 3}]->(p);

// --- User 4: wants Peace Lily → completed ---
CREATE (r4:Request {req_id: 4, req_timestamp: datetime('2026-03-18T09:00:00'), status: 'completed'});
MATCH (u:User {user_id: 4}),  (r:Request {req_id: 4}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 4}), (p:Plant {plant_id: 9})  CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 5: wants Venus Flytrap → countered (out of stock at requested location, worker offered Pitcher Plant instead) ---
CREATE (r5:Request {req_id: 5, req_timestamp: datetime('2026-03-28T16:00:00'), status: 'countered', req_worker_note: 'Venus Flytrap currently out of stock. Suggesting Pitcher Plant as an alternative.'});
MATCH (u:User {user_id: 5}),  (r:Request {req_id: 5}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 5}), (p:Plant {plant_id: 18}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 6: wants ZZ Plant + Chinese Evergreen → completed ---
CREATE (r6:Request {req_id: 6, req_timestamp: datetime('2026-03-30T11:00:00'), status: 'completed'});
MATCH (u:User {user_id: 6}),  (r:Request {req_id: 6}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 6}), (p:Plant {plant_id: 14}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);
MATCH (r:Request {req_id: 6}), (p:Plant {plant_id: 26}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 7: wants Monstera + Philodendron Birkin → completed ---
CREATE (r7:Request {req_id: 7, req_timestamp: datetime('2026-03-18T13:00:00'), status: 'completed'});
MATCH (u:User {user_id: 7}),  (r:Request {req_id: 7}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 7}), (p:Plant {plant_id: 2})  CREATE (r)-[:CONTAINS {quantity: 1}]->(p);
MATCH (r:Request {req_id: 7}), (p:Plant {plant_id: 30}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 8: wants 2x Lavender → completed ---
CREATE (r8:Request {req_id: 8, req_timestamp: datetime('2026-03-28T07:00:00'), status: 'completed'});
MATCH (u:User {user_id: 8}),  (r:Request {req_id: 8}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 8}), (p:Plant {plant_id: 4})  CREATE (r)-[:CONTAINS {quantity: 2}]->(p);

// --- User 9: wants Boston Fern → completed ---
CREATE (r9:Request {req_id: 9, req_timestamp: datetime('2026-04-02T10:00:00'), status: 'completed'});
MATCH (u:User {user_id: 9}),  (r:Request {req_id: 9}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 9}), (p:Plant {plant_id: 16}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 10: wants 4x Hosta → completed ---
CREATE (r10:Request {req_id: 10, req_timestamp: datetime('2026-03-27T09:00:00'), status: 'completed'});
MATCH (u:User {user_id: 10}), (r:Request {req_id: 10}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 10}), (p:Plant {plant_id: 28}) CREATE (r)-[:CONTAINS {quantity: 4}]->(p);

// --- User 11: wants Snake Plant → completed ---
CREATE (r11:Request {req_id: 11, req_timestamp: datetime('2026-03-31T08:00:00'), status: 'completed'});
MATCH (u:User {user_id: 11}), (r:Request {req_id: 11}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 11}), (p:Plant {plant_id: 5})  CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 12: wants Rubber Tree → completed ---
CREATE (r12:Request {req_id: 12, req_timestamp: datetime('2026-04-02T14:00:00'), status: 'completed'});
MATCH (u:User {user_id: 12}), (r:Request {req_id: 12}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 12}), (p:Plant {plant_id: 22}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 13: wants Peace Lily + Pothos → completed ---
CREATE (r13:Request {req_id: 13, req_timestamp: datetime('2026-03-08T09:00:00'), status: 'completed'});
MATCH (u:User {user_id: 13}), (r:Request {req_id: 13}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 13}), (p:Plant {plant_id: 9})  CREATE (r)-[:CONTAINS {quantity: 1}]->(p);
MATCH (r:Request {req_id: 13}), (p:Plant {plant_id: 10}) CREATE (r)-[:CONTAINS {quantity: 2}]->(p);

// --- User 14: wants Thyme + 3x Coriander → completed ---
CREATE (r14:Request {req_id: 14, req_timestamp: datetime('2026-03-18T07:30:00'), status: 'completed'});
MATCH (u:User {user_id: 14}), (r:Request {req_id: 14}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 14}), (p:Plant {plant_id: 23}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);
MATCH (r:Request {req_id: 14}), (p:Plant {plant_id: 31}) CREATE (r)-[:CONTAINS {quantity: 3}]->(p);

// --- User 15: wants Wisteria → completed ---
CREATE (r15:Request {req_id: 15, req_timestamp: datetime('2026-04-03T10:00:00'), status: 'completed'});
MATCH (u:User {user_id: 15}), (r:Request {req_id: 15}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 15}), (p:Plant {plant_id: 27}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 16: wants 2x Aloe Vera → completed ---
CREATE (r16:Request {req_id: 16, req_timestamp: datetime('2026-04-05T09:00:00'), status: 'completed'});
MATCH (u:User {user_id: 16}), (r:Request {req_id: 16}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 16}), (p:Plant {plant_id: 1})  CREATE (r)-[:CONTAINS {quantity: 2}]->(p);

// --- User 17: wants English Ivy → completed ---
CREATE (r17:Request {req_id: 17, req_timestamp: datetime('2026-04-07T14:00:00'), status: 'completed'});
MATCH (u:User {user_id: 17}), (r:Request {req_id: 17}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 17}), (p:Plant {plant_id: 15}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 18: wants 2x Water Hyacinth → completed ---
CREATE (r18:Request {req_id: 18, req_timestamp: datetime('2026-04-01T10:00:00'), status: 'completed'});
MATCH (u:User {user_id: 18}), (r:Request {req_id: 18}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 18}), (p:Plant {plant_id: 34}) CREATE (r)-[:CONTAINS {quantity: 2}]->(p);

// --- User 19: wants Aloe Vera → completed ---
CREATE (r19:Request {req_id: 19, req_timestamp: datetime('2026-04-06T09:30:00'), status: 'completed'});
MATCH (u:User {user_id: 19}), (r:Request {req_id: 19}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 19}), (p:Plant {plant_id: 1})  CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 20: wants Dracaena Marginata → completed ---
CREATE (r20:Request {req_id: 20, req_timestamp: datetime('2026-04-05T08:00:00'), status: 'completed'});
MATCH (u:User {user_id: 20}), (r:Request {req_id: 20}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 20}), (p:Plant {plant_id: 20}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 3: second request, Bonsai Ficus → pending ---
CREATE (r21:Request {req_id: 21, req_timestamp: datetime('2026-04-10T11:00:00'), status: 'pending'});
MATCH (u:User {user_id: 3}),  (r:Request {req_id: 21}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 21}), (p:Plant {plant_id: 24}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 9: second request, Areca Palm → pending ---
CREATE (r22:Request {req_id: 22, req_timestamp: datetime('2026-04-10T15:00:00'), status: 'pending'});
MATCH (u:User {user_id: 9}),  (r:Request {req_id: 22}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 22}), (p:Plant {plant_id: 17}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 5: second request (after countered r5 was rejected), Pitcher Plant → accepted ---
CREATE (r23:Request {req_id: 23, req_timestamp: datetime('2026-04-08T10:00:00'), status: 'accepted'});
MATCH (u:User {user_id: 5}),  (r:Request {req_id: 23}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 23}), (p:Plant {plant_id: 33}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);

// --- User 12: second request, Fiddle Leaf Fig → countered (worker reduced qty due to stock) ---
CREATE (r24:Request {req_id: 24, req_timestamp: datetime('2026-04-09T14:00:00'), status: 'countered', req_worker_note: 'Only 1 unit available at your preferred location, adjusted quantity from 2 to 1.'});
MATCH (u:User {user_id: 12}), (r:Request {req_id: 24}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 24}), (p:Plant {plant_id: 6})  CREATE (r)-[:CONTAINS {quantity: 2}]->(p);

// --- User 15: second request, Dwarf Lemon Tree → rejected (unavailable in region) ---
CREATE (r25:Request {req_id: 25, req_timestamp: datetime('2026-04-07T09:00:00'), status: 'rejected', req_worker_note: 'Dwarf Lemon Tree is not currently available at any location near you.'});
MATCH (u:User {user_id: 15}), (r:Request {req_id: 25}) CREATE (u)-[:MAKES]->(r);
MATCH (r:Request {req_id: 25}), (p:Plant {plant_id: 25}) CREATE (r)-[:CONTAINS {quantity: 1}]->(p);


// ----------------------------------------------------------
//  ADD — Transactions + FULFILLS
//  One Transaction per completed Request.
//  purchase_id mirrors req_id for traceability in this seed.
// ----------------------------------------------------------
CREATE (:Transaction {purchase_id: 1,  timestamp: datetime('2026-03-21T11:00:00')});
CREATE (:Transaction {purchase_id: 2,  timestamp: datetime('2026-03-15T09:30:00')});
CREATE (:Transaction {purchase_id: 3,  timestamp: datetime('2026-03-01T14:30:00')});
CREATE (:Transaction {purchase_id: 4,  timestamp: datetime('2026-03-19T10:00:00')});
CREATE (:Transaction {purchase_id: 6,  timestamp: datetime('2026-03-31T12:00:00')});
CREATE (:Transaction {purchase_id: 7,  timestamp: datetime('2026-03-19T14:00:00')});
CREATE (:Transaction {purchase_id: 8,  timestamp: datetime('2026-03-29T08:30:00')});
CREATE (:Transaction {purchase_id: 9,  timestamp: datetime('2026-04-03T11:00:00')});
CREATE (:Transaction {purchase_id: 10, timestamp: datetime('2026-03-28T10:00:00')});
CREATE (:Transaction {purchase_id: 11, timestamp: datetime('2026-04-01T09:00:00')});
CREATE (:Transaction {purchase_id: 12, timestamp: datetime('2026-04-03T15:00:00')});
CREATE (:Transaction {purchase_id: 13, timestamp: datetime('2026-03-09T10:00:00')});
CREATE (:Transaction {purchase_id: 14, timestamp: datetime('2026-03-19T08:30:00')});
CREATE (:Transaction {purchase_id: 15, timestamp: datetime('2026-04-04T11:00:00')});
CREATE (:Transaction {purchase_id: 16, timestamp: datetime('2026-04-06T10:00:00')});
CREATE (:Transaction {purchase_id: 17, timestamp: datetime('2026-04-08T15:00:00')});
CREATE (:Transaction {purchase_id: 18, timestamp: datetime('2026-04-02T11:00:00')});
CREATE (:Transaction {purchase_id: 19, timestamp: datetime('2026-04-07T10:00:00')});
CREATE (:Transaction {purchase_id: 20, timestamp: datetime('2026-04-06T09:00:00')});

MATCH (t:Transaction {purchase_id: 1}),  (r:Request {req_id: 1})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 2}),  (r:Request {req_id: 2})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 3}),  (r:Request {req_id: 3})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 4}),  (r:Request {req_id: 4})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 6}),  (r:Request {req_id: 6})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 7}),  (r:Request {req_id: 7})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 8}),  (r:Request {req_id: 8})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 9}),  (r:Request {req_id: 9})  CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 10}), (r:Request {req_id: 10}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 11}), (r:Request {req_id: 11}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 12}), (r:Request {req_id: 12}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 13}), (r:Request {req_id: 13}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 14}), (r:Request {req_id: 14}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 15}), (r:Request {req_id: 15}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 16}), (r:Request {req_id: 16}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 17}), (r:Request {req_id: 17}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 18}), (r:Request {req_id: 18}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 19}), (r:Request {req_id: 19}) CREATE (t)-[:FULFILLS]->(r);
MATCH (t:Transaction {purchase_id: 20}), (r:Request {req_id: 20}) CREATE (t)-[:FULFILLS]->(r);
