// ============================================================
//  PLANT RECOMMENDER — Neo4j Seed Data
//
//  Architecture note: this graph stores identity + signals only.
//  Full entity data (plant descriptions, user profiles, etc.)
//  lives in the relational DB. Nodes here carry only what is
//  needed to traverse and score recommendations.
//
//  Schema:
//    (User)-[:VIEWED {view_count, first_viewed_at, last_viewed_at}]->(Plant)
//    (User)-[:LIKED {timestamp}]->(Plant)
//    (User)-[:LIKED {timestamp}]->(PlantCategory)
//    (User)-[:LIKED {timestamp}]->(Location)
//    (User)-[:ADDED_TO_CART {timestamp}]->(Plant)
//    (User)-[:PURCHASED {timestamp, quantity}]->(Plant)
//    (User)-[:SEARCHED]->(Search {query, min_price, max_price, category_filter, timestamp})
//    (Plant)-[:BELONGS_TO]->(PlantCategory)
//    (Plant)-[:AVAILABLE_IN]->(Location)
// ============================================================


// ----------------------------------------------------------
//  USERS  (identity only — full profile in relational DB)
// ----------------------------------------------------------
CREATE (:User {user_id: 1});
CREATE (:User {user_id: 2});
CREATE (:User {user_id: 3});
CREATE (:User {user_id: 4});
CREATE (:User {user_id: 5});
CREATE (:User {user_id: 6});
CREATE (:User {user_id: 7});
CREATE (:User {user_id: 8});
CREATE (:User {user_id: 9});
CREATE (:User {user_id: 10});
CREATE (:User {user_id: 11});
CREATE (:User {user_id: 12});
CREATE (:User {user_id: 13});
CREATE (:User {user_id: 14});
CREATE (:User {user_id: 15});
CREATE (:User {user_id: 16});
CREATE (:User {user_id: 17});
CREATE (:User {user_id: 18});
CREATE (:User {user_id: 19});
CREATE (:User {user_id: 20});


// ----------------------------------------------------------
//  PLANT CATEGORIES  (name kept for readable Cypher results)
// ----------------------------------------------------------
CREATE (:PlantCategory {cat_id: 1,  name: 'Succulents'});
CREATE (:PlantCategory {cat_id: 2,  name: 'Tropical'});
CREATE (:PlantCategory {cat_id: 3,  name: 'Herbs'});
CREATE (:PlantCategory {cat_id: 4,  name: 'Indoor'});
CREATE (:PlantCategory {cat_id: 5,  name: 'Outdoor'});
CREATE (:PlantCategory {cat_id: 6,  name: 'Flowering'});
CREATE (:PlantCategory {cat_id: 7,  name: 'Air Purifying'});
CREATE (:PlantCategory {cat_id: 8,  name: 'Climbing'});
CREATE (:PlantCategory {cat_id: 9,  name: 'Aquatic'});
CREATE (:PlantCategory {cat_id: 10, name: 'Bonsai'});
CREATE (:PlantCategory {cat_id: 11, name: 'Ferns'});
CREATE (:PlantCategory {cat_id: 12, name: 'Palms'});
CREATE (:PlantCategory {cat_id: 13, name: 'Cacti'});
CREATE (:PlantCategory {cat_id: 14, name: 'Fruit Trees'});
CREATE (:PlantCategory {cat_id: 15, name: 'Carnivorous'});


// ----------------------------------------------------------
//  LOCATIONS  (store locations — lat/lng in Serbia)
// ----------------------------------------------------------
CREATE (:Location {location_id: 1, name: 'Belgrade Centar',   lat: 44.8176, lng: 20.4569});
CREATE (:Location {location_id: 2, name: 'Belgrade Novi Beograd', lat: 44.8069, lng: 20.3910});
CREATE (:Location {location_id: 3, name: 'Novi Sad Centar',   lat: 45.2671, lng: 19.8335});
CREATE (:Location {location_id: 4, name: 'Novi Sad Liman',    lat: 45.2500, lng: 19.8208});
CREATE (:Location {location_id: 5, name: 'Niš Centar',        lat: 43.3209, lng: 21.8954});
CREATE (:Location {location_id: 6, name: 'Kragujevac',        lat: 44.0165, lng: 20.9114});
CREATE (:Location {location_id: 7, name: 'Subotica',          lat: 46.1000, lng: 19.6667});
CREATE (:Location {location_id: 8, name: 'Čačak',             lat: 43.8914, lng: 20.3497});


// ----------------------------------------------------------
//  PLANTS  (plant_id + name only — full data in relational DB)
// ----------------------------------------------------------
CREATE (:Plant {plant_id: 1,  name: 'Aloe Vera'});
CREATE (:Plant {plant_id: 2,  name: 'Monstera Deliciosa'});
CREATE (:Plant {plant_id: 3,  name: 'Basil'});
CREATE (:Plant {plant_id: 4,  name: 'Lavender'});
CREATE (:Plant {plant_id: 5,  name: 'Snake Plant'});
CREATE (:Plant {plant_id: 6,  name: 'Ficus Lyrata'});
CREATE (:Plant {plant_id: 7,  name: 'Mint'});
CREATE (:Plant {plant_id: 8,  name: 'Golden Barrel Cactus'});
CREATE (:Plant {plant_id: 9,  name: 'Peace Lily'});
CREATE (:Plant {plant_id: 10, name: 'Pothos'});
CREATE (:Plant {plant_id: 11, name: 'Rosemary'});
CREATE (:Plant {plant_id: 12, name: 'Phalaenopsis Orchid'});
CREATE (:Plant {plant_id: 13, name: 'Spider Plant'});
CREATE (:Plant {plant_id: 14, name: 'ZZ Plant'});
CREATE (:Plant {plant_id: 15, name: 'English Ivy'});
CREATE (:Plant {plant_id: 16, name: 'Boston Fern'});
CREATE (:Plant {plant_id: 17, name: 'Areca Palm'});
CREATE (:Plant {plant_id: 18, name: 'Venus Flytrap'});
CREATE (:Plant {plant_id: 19, name: 'Jade Plant'});
CREATE (:Plant {plant_id: 20, name: 'Dracaena Marginata'});
CREATE (:Plant {plant_id: 21, name: 'Geranium'});
CREATE (:Plant {plant_id: 22, name: 'Rubber Tree'});
CREATE (:Plant {plant_id: 23, name: 'Thyme'});
CREATE (:Plant {plant_id: 24, name: 'Bonsai Ficus'});
CREATE (:Plant {plant_id: 25, name: 'Dwarf Lemon Tree'});
CREATE (:Plant {plant_id: 26, name: 'Chinese Evergreen'});
CREATE (:Plant {plant_id: 27, name: 'Wisteria'});
CREATE (:Plant {plant_id: 28, name: 'Hosta'});
CREATE (:Plant {plant_id: 29, name: 'Echeveria'});
CREATE (:Plant {plant_id: 30, name: 'Philodendron Birkin'});
CREATE (:Plant {plant_id: 31, name: 'Coriander'});
CREATE (:Plant {plant_id: 32, name: 'African Violet'});
CREATE (:Plant {plant_id: 33, name: 'Pitcher Plant'});
CREATE (:Plant {plant_id: 34, name: 'Water Hyacinth'});
CREATE (:Plant {plant_id: 35, name: 'Calathea Orbifolia'});


// ----------------------------------------------------------
//  Plant → PlantCategory  BELONGS_TO
// ----------------------------------------------------------
MATCH (p:Plant {plant_id: 1}),  (c:PlantCategory {cat_id: 1})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 1}),  (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 2}),  (c:PlantCategory {cat_id: 2})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 2}),  (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 3}),  (c:PlantCategory {cat_id: 3})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 4}),  (c:PlantCategory {cat_id: 3})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 4}),  (c:PlantCategory {cat_id: 5})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 5}),  (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 5}),  (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 6}),  (c:PlantCategory {cat_id: 2})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 6}),  (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 7}),  (c:PlantCategory {cat_id: 3})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 8}),  (c:PlantCategory {cat_id: 13}) CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 8}),  (c:PlantCategory {cat_id: 1})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 9}),  (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 9}),  (c:PlantCategory {cat_id: 6})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 9}),  (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 10}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 10}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 10}), (c:PlantCategory {cat_id: 8})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 11}), (c:PlantCategory {cat_id: 3})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 11}), (c:PlantCategory {cat_id: 5})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 12}), (c:PlantCategory {cat_id: 6})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 12}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 13}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 13}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 14}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 15}), (c:PlantCategory {cat_id: 8})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 15}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 16}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 16}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 17}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 17}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 18}), (c:PlantCategory {cat_id: 15}) CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 19}), (c:PlantCategory {cat_id: 1})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 19}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 20}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 20}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 21}), (c:PlantCategory {cat_id: 6})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 21}), (c:PlantCategory {cat_id: 5})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 22}), (c:PlantCategory {cat_id: 2})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 22}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 23}), (c:PlantCategory {cat_id: 3})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 23}), (c:PlantCategory {cat_id: 5})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 24}), (c:PlantCategory {cat_id: 10}) CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 25}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 25}), (c:PlantCategory {cat_id: 5})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 26}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 26}), (c:PlantCategory {cat_id: 7})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 27}), (c:PlantCategory {cat_id: 8})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 27}), (c:PlantCategory {cat_id: 6})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 28}), (c:PlantCategory {cat_id: 5})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 29}), (c:PlantCategory {cat_id: 1})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 30}), (c:PlantCategory {cat_id: 2})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 30}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 31}), (c:PlantCategory {cat_id: 3})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 32}), (c:PlantCategory {cat_id: 6})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 32}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 33}), (c:PlantCategory {cat_id: 15}) CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 34}), (c:PlantCategory {cat_id: 9})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 35}), (c:PlantCategory {cat_id: 2})  CREATE (p)-[:BELONGS_TO]->(c);
MATCH (p:Plant {plant_id: 35}), (c:PlantCategory {cat_id: 4})  CREATE (p)-[:BELONGS_TO]->(c);


// ----------------------------------------------------------
//  Plant → Location  AVAILABLE_IN
//  (each plant is stocked in 1–3 stores)
// ----------------------------------------------------------
MATCH (p:Plant {plant_id: 1}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 1}),  (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 2}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 2}),  (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 2}),  (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 3}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 3}),  (l:Location {location_id: 4}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 3}),  (l:Location {location_id: 7}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 4}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 4}),  (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 5}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 5}),  (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 5}),  (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 5}),  (l:Location {location_id: 6}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 6}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 6}),  (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 7}),  (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 7}),  (l:Location {location_id: 4}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 7}),  (l:Location {location_id: 7}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 8}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 8}),  (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 9}),  (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 9}),  (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 9}),  (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 10}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 10}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 10}), (l:Location {location_id: 4}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 10}), (l:Location {location_id: 6}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 11}), (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 11}), (l:Location {location_id: 8}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 12}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 12}), (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 13}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 13}), (l:Location {location_id: 4}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 14}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 14}), (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 14}), (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 15}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 16}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 16}), (l:Location {location_id: 6}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 17}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 17}), (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 18}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 18}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 19}), (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 19}), (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 20}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 20}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 21}), (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 21}), (l:Location {location_id: 8}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 22}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 22}), (l:Location {location_id: 4}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 23}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 23}), (l:Location {location_id: 7}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 24}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 25}), (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 25}), (l:Location {location_id: 6}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 26}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 26}), (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 27}), (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 27}), (l:Location {location_id: 8}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 28}), (l:Location {location_id: 5}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 28}), (l:Location {location_id: 8}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 29}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 29}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 30}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 30}), (l:Location {location_id: 4}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 31}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 31}), (l:Location {location_id: 7}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 32}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 32}), (l:Location {location_id: 6}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 33}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 34}), (l:Location {location_id: 3}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 34}), (l:Location {location_id: 7}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 35}), (l:Location {location_id: 1}) CREATE (p)-[:AVAILABLE_IN]->(l);
MATCH (p:Plant {plant_id: 35}), (l:Location {location_id: 2}) CREATE (p)-[:AVAILABLE_IN]->(l);


// ----------------------------------------------------------
//  User → Plant  VIEWED
//  Properties: view_count, first_viewed_at, last_viewed_at
//  High view_count = strong interest signal even without a like
// ----------------------------------------------------------
MATCH (u:User {user_id: 1}),  (p:Plant {plant_id: 2})  CREATE (u)-[:VIEWED {view_count: 7,  first_viewed_at: datetime('2026-02-10T10:00:00'), last_viewed_at: datetime('2026-04-01T18:22:00')}]->(p);
MATCH (u:User {user_id: 1}),  (p:Plant {plant_id: 5})  CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-05T09:10:00'), last_viewed_at: datetime('2026-03-20T11:00:00')}]->(p);
MATCH (u:User {user_id: 1}),  (p:Plant {plant_id: 30}) CREATE (u)-[:VIEWED {view_count: 2,  first_viewed_at: datetime('2026-04-02T14:00:00'), last_viewed_at: datetime('2026-04-03T09:30:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 3})  CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-01-15T08:30:00'), last_viewed_at: datetime('2026-03-28T07:45:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 7})  CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-02-01T12:00:00'), last_viewed_at: datetime('2026-03-15T10:20:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 11}) CREATE (u)-[:VIEWED {view_count: 6,  first_viewed_at: datetime('2026-01-20T09:00:00'), last_viewed_at: datetime('2026-04-05T08:10:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 31}) CREATE (u)-[:VIEWED {view_count: 2,  first_viewed_at: datetime('2026-03-10T11:00:00'), last_viewed_at: datetime('2026-03-12T09:00:00')}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 1})  CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-02-20T15:00:00'), last_viewed_at: datetime('2026-04-08T16:10:00')}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 19}) CREATE (u)-[:VIEWED {view_count: 8,  first_viewed_at: datetime('2026-01-30T10:00:00'), last_viewed_at: datetime('2026-04-09T20:00:00')}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 29}) CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-02-14T13:00:00'), last_viewed_at: datetime('2026-04-07T12:30:00')}]->(p);
MATCH (u:User {user_id: 4}),  (p:Plant {plant_id: 9})  CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-01T09:00:00'), last_viewed_at: datetime('2026-03-22T14:00:00')}]->(p);
MATCH (u:User {user_id: 4}),  (p:Plant {plant_id: 12}) CREATE (u)-[:VIEWED {view_count: 9,  first_viewed_at: datetime('2026-02-05T11:00:00'), last_viewed_at: datetime('2026-04-10T17:00:00')}]->(p);
MATCH (u:User {user_id: 4}),  (p:Plant {plant_id: 32}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-03-18T10:30:00'), last_viewed_at: datetime('2026-04-06T15:45:00')}]->(p);
MATCH (u:User {user_id: 5}),  (p:Plant {plant_id: 24}) CREATE (u)-[:VIEWED {view_count: 11, first_viewed_at: datetime('2026-01-10T08:00:00'), last_viewed_at: datetime('2026-04-09T21:00:00')}]->(p);
MATCH (u:User {user_id: 5}),  (p:Plant {plant_id: 33}) CREATE (u)-[:VIEWED {view_count: 6,  first_viewed_at: datetime('2026-02-08T14:00:00'), last_viewed_at: datetime('2026-04-01T10:00:00')}]->(p);
MATCH (u:User {user_id: 5}),  (p:Plant {plant_id: 18}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-03-03T16:00:00'), last_viewed_at: datetime('2026-03-30T19:00:00')}]->(p);
MATCH (u:User {user_id: 6}),  (p:Plant {plant_id: 14}) CREATE (u)-[:VIEWED {view_count: 2,  first_viewed_at: datetime('2026-03-25T09:00:00'), last_viewed_at: datetime('2026-04-04T08:30:00')}]->(p);
MATCH (u:User {user_id: 6}),  (p:Plant {plant_id: 5})  CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-02-18T10:00:00'), last_viewed_at: datetime('2026-04-08T09:00:00')}]->(p);
MATCH (u:User {user_id: 6}),  (p:Plant {plant_id: 26}) CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-15T13:00:00'), last_viewed_at: datetime('2026-04-02T11:00:00')}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 2})  CREATE (u)-[:VIEWED {view_count: 6,  first_viewed_at: datetime('2026-02-12T11:00:00'), last_viewed_at: datetime('2026-04-07T14:00:00')}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 35}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-03-10T10:00:00'), last_viewed_at: datetime('2026-04-05T16:00:00')}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 30}) CREATE (u)-[:VIEWED {view_count: 7,  first_viewed_at: datetime('2026-02-20T09:00:00'), last_viewed_at: datetime('2026-04-09T10:00:00')}]->(p);
MATCH (u:User {user_id: 8}),  (p:Plant {plant_id: 4})  CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-08T08:00:00'), last_viewed_at: datetime('2026-03-29T07:30:00')}]->(p);
MATCH (u:User {user_id: 8}),  (p:Plant {plant_id: 21}) CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-02-25T14:00:00'), last_viewed_at: datetime('2026-04-06T13:00:00')}]->(p);
MATCH (u:User {user_id: 9}),  (p:Plant {plant_id: 16}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-03-02T10:00:00'), last_viewed_at: datetime('2026-04-03T11:00:00')}]->(p);
MATCH (u:User {user_id: 9}),  (p:Plant {plant_id: 17}) CREATE (u)-[:VIEWED {view_count: 6,  first_viewed_at: datetime('2026-02-15T15:00:00'), last_viewed_at: datetime('2026-04-08T17:00:00')}]->(p);
MATCH (u:User {user_id: 9}),  (p:Plant {plant_id: 13}) CREATE (u)-[:VIEWED {view_count: 2,  first_viewed_at: datetime('2026-04-01T09:30:00'), last_viewed_at: datetime('2026-04-04T10:00:00')}]->(p);
MATCH (u:User {user_id: 10}), (p:Plant {plant_id: 25}) CREATE (u)-[:VIEWED {view_count: 8,  first_viewed_at: datetime('2026-01-25T11:00:00'), last_viewed_at: datetime('2026-04-09T12:00:00')}]->(p);
MATCH (u:User {user_id: 10}), (p:Plant {plant_id: 28}) CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-05T10:00:00'), last_viewed_at: datetime('2026-03-28T09:00:00')}]->(p);
MATCH (u:User {user_id: 11}), (p:Plant {plant_id: 5})  CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-02-28T09:00:00'), last_viewed_at: datetime('2026-04-07T08:30:00')}]->(p);
MATCH (u:User {user_id: 11}), (p:Plant {plant_id: 14}) CREATE (u)-[:VIEWED {view_count: 6,  first_viewed_at: datetime('2026-02-10T10:00:00'), last_viewed_at: datetime('2026-04-08T11:00:00')}]->(p);
MATCH (u:User {user_id: 12}), (p:Plant {plant_id: 6})  CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-03-01T14:00:00'), last_viewed_at: datetime('2026-04-05T15:00:00')}]->(p);
MATCH (u:User {user_id: 12}), (p:Plant {plant_id: 22}) CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-20T11:00:00'), last_viewed_at: datetime('2026-04-03T10:30:00')}]->(p);
MATCH (u:User {user_id: 13}), (p:Plant {plant_id: 9})  CREATE (u)-[:VIEWED {view_count: 7,  first_viewed_at: datetime('2026-02-01T09:00:00'), last_viewed_at: datetime('2026-04-09T09:00:00')}]->(p);
MATCH (u:User {user_id: 13}), (p:Plant {plant_id: 10}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-02-22T10:00:00'), last_viewed_at: datetime('2026-04-06T12:00:00')}]->(p);
MATCH (u:User {user_id: 14}), (p:Plant {plant_id: 3})  CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-12T08:00:00'), last_viewed_at: datetime('2026-04-01T07:45:00')}]->(p);
MATCH (u:User {user_id: 14}), (p:Plant {plant_id: 23}) CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-02-28T09:00:00'), last_viewed_at: datetime('2026-04-08T08:00:00')}]->(p);
MATCH (u:User {user_id: 15}), (p:Plant {plant_id: 24}) CREATE (u)-[:VIEWED {view_count: 9,  first_viewed_at: datetime('2026-01-20T10:00:00'), last_viewed_at: datetime('2026-04-10T20:00:00')}]->(p);
MATCH (u:User {user_id: 15}), (p:Plant {plant_id: 27}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-03-01T11:00:00'), last_viewed_at: datetime('2026-04-04T10:00:00')}]->(p);
MATCH (u:User {user_id: 16}), (p:Plant {plant_id: 1})  CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-15T09:00:00'), last_viewed_at: datetime('2026-04-05T10:00:00')}]->(p);
MATCH (u:User {user_id: 16}), (p:Plant {plant_id: 8})  CREATE (u)-[:VIEWED {view_count: 6,  first_viewed_at: datetime('2026-02-18T12:00:00'), last_viewed_at: datetime('2026-04-07T11:00:00')}]->(p);
MATCH (u:User {user_id: 17}), (p:Plant {plant_id: 2})  CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-02-10T10:00:00'), last_viewed_at: datetime('2026-04-06T09:00:00')}]->(p);
MATCH (u:User {user_id: 17}), (p:Plant {plant_id: 15}) CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-22T14:00:00'), last_viewed_at: datetime('2026-04-08T15:00:00')}]->(p);
MATCH (u:User {user_id: 18}), (p:Plant {plant_id: 34}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-03-10T10:00:00'), last_viewed_at: datetime('2026-04-02T11:00:00')}]->(p);
MATCH (u:User {user_id: 18}), (p:Plant {plant_id: 7})  CREATE (u)-[:VIEWED {view_count: 2,  first_viewed_at: datetime('2026-04-01T08:00:00'), last_viewed_at: datetime('2026-04-05T09:30:00')}]->(p);
MATCH (u:User {user_id: 19}), (p:Plant {plant_id: 29}) CREATE (u)-[:VIEWED {view_count: 5,  first_viewed_at: datetime('2026-02-20T10:00:00'), last_viewed_at: datetime('2026-04-09T18:00:00')}]->(p);
MATCH (u:User {user_id: 19}), (p:Plant {plant_id: 1})  CREATE (u)-[:VIEWED {view_count: 3,  first_viewed_at: datetime('2026-03-14T11:00:00'), last_viewed_at: datetime('2026-04-07T10:00:00')}]->(p);
MATCH (u:User {user_id: 20}), (p:Plant {plant_id: 20}) CREATE (u)-[:VIEWED {view_count: 4,  first_viewed_at: datetime('2026-03-05T09:00:00'), last_viewed_at: datetime('2026-04-06T08:30:00')}]->(p);
MATCH (u:User {user_id: 20}), (p:Plant {plant_id: 26}) CREATE (u)-[:VIEWED {view_count: 7,  first_viewed_at: datetime('2026-02-12T10:00:00'), last_viewed_at: datetime('2026-04-10T09:00:00')}]->(p);


// ----------------------------------------------------------
//  User → Plant  LIKED
// ----------------------------------------------------------
MATCH (u:User {user_id: 1}),  (p:Plant {plant_id: 2})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-15T18:30:00')}]->(p);
MATCH (u:User {user_id: 1}),  (p:Plant {plant_id: 5})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-20T11:05:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 11}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-28T08:00:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 7})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-10T10:30:00')}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 19}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-01T20:10:00')}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 29}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-07T12:35:00')}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 1})  CREATE (u)-[:LIKED {timestamp: datetime('2026-04-08T16:15:00')}]->(p);
MATCH (u:User {user_id: 4}),  (p:Plant {plant_id: 12}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-25T17:00:00')}]->(p);
MATCH (u:User {user_id: 5}),  (p:Plant {plant_id: 24}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-20T21:05:00')}]->(p);
MATCH (u:User {user_id: 5}),  (p:Plant {plant_id: 18}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-30T19:10:00')}]->(p);
MATCH (u:User {user_id: 6}),  (p:Plant {plant_id: 5})  CREATE (u)-[:LIKED {timestamp: datetime('2026-04-08T09:10:00')}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 2})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-18T14:05:00')}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 30}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-05T10:10:00')}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 35}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-05T16:05:00')}]->(p);
MATCH (u:User {user_id: 8}),  (p:Plant {plant_id: 21}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-04T13:05:00')}]->(p);
MATCH (u:User {user_id: 9}),  (p:Plant {plant_id: 17}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-08T17:05:00')}]->(p);
MATCH (u:User {user_id: 10}), (p:Plant {plant_id: 25}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-01T12:10:00')}]->(p);
MATCH (u:User {user_id: 11}), (p:Plant {plant_id: 14}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-08T11:10:00')}]->(p);
MATCH (u:User {user_id: 11}), (p:Plant {plant_id: 5})  CREATE (u)-[:LIKED {timestamp: datetime('2026-04-07T08:35:00')}]->(p);
MATCH (u:User {user_id: 12}), (p:Plant {plant_id: 6})  CREATE (u)-[:LIKED {timestamp: datetime('2026-04-03T15:05:00')}]->(p);
MATCH (u:User {user_id: 13}), (p:Plant {plant_id: 9})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-30T09:05:00')}]->(p);
MATCH (u:User {user_id: 14}), (p:Plant {plant_id: 23}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-08T08:10:00')}]->(p);
MATCH (u:User {user_id: 15}), (p:Plant {plant_id: 24}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-08T20:05:00')}]->(p);
MATCH (u:User {user_id: 16}), (p:Plant {plant_id: 8})  CREATE (u)-[:LIKED {timestamp: datetime('2026-04-07T11:05:00')}]->(p);
MATCH (u:User {user_id: 17}), (p:Plant {plant_id: 2})  CREATE (u)-[:LIKED {timestamp: datetime('2026-04-04T09:05:00')}]->(p);
MATCH (u:User {user_id: 19}), (p:Plant {plant_id: 29}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-09T18:05:00')}]->(p);
MATCH (u:User {user_id: 20}), (p:Plant {plant_id: 26}) CREATE (u)-[:LIKED {timestamp: datetime('2026-04-10T09:10:00')}]->(p);


// ----------------------------------------------------------
//  User → Plant  ADDED_TO_CART
// ----------------------------------------------------------
MATCH (u:User {user_id: 1}),  (p:Plant {plant_id: 2})  CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-01T18:30:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 11}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-05T08:20:00')}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 3})  CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-03-28T07:50:00')}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 19}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-09T20:10:00')}]->(p);
MATCH (u:User {user_id: 4}),  (p:Plant {plant_id: 12}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-10T17:10:00')}]->(p);
MATCH (u:User {user_id: 4}),  (p:Plant {plant_id: 32}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-06T15:50:00')}]->(p);
MATCH (u:User {user_id: 5}),  (p:Plant {plant_id: 24}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-09T21:10:00')}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 30}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-09T10:10:00')}]->(p);
MATCH (u:User {user_id: 9}),  (p:Plant {plant_id: 17}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-08T17:10:00')}]->(p);
MATCH (u:User {user_id: 10}), (p:Plant {plant_id: 25}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-09T12:15:00')}]->(p);
MATCH (u:User {user_id: 13}), (p:Plant {plant_id: 9})  CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-09T09:10:00')}]->(p);
MATCH (u:User {user_id: 13}), (p:Plant {plant_id: 10}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-06T12:10:00')}]->(p);
MATCH (u:User {user_id: 15}), (p:Plant {plant_id: 24}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-10T20:10:00')}]->(p);
MATCH (u:User {user_id: 16}), (p:Plant {plant_id: 8})  CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-07T11:10:00')}]->(p);
MATCH (u:User {user_id: 20}), (p:Plant {plant_id: 26}) CREATE (u)-[:ADDED_TO_CART {timestamp: datetime('2026-04-10T09:15:00')}]->(p);


// ----------------------------------------------------------
//  User → Plant  PURCHASED
//  quantity reflects single vs. bundle buys
// ----------------------------------------------------------
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 3})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-29T09:00:00'), quantity: 2}]->(p);
MATCH (u:User {user_id: 2}),  (p:Plant {plant_id: 7})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-16T11:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 3}),  (p:Plant {plant_id: 29}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-01T14:00:00'), quantity: 3}]->(p);
MATCH (u:User {user_id: 4}),  (p:Plant {plant_id: 9})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-23T10:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 5}),  (p:Plant {plant_id: 33}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-15T15:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 6}),  (p:Plant {plant_id: 14}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-05T09:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 7}),  (p:Plant {plant_id: 2})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-20T14:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 8}),  (p:Plant {plant_id: 4})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-30T08:00:00'), quantity: 2}]->(p);
MATCH (u:User {user_id: 9}),  (p:Plant {plant_id: 16}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-04T11:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 10}), (p:Plant {plant_id: 28}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-29T10:00:00'), quantity: 4}]->(p);
MATCH (u:User {user_id: 11}), (p:Plant {plant_id: 5})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-02T09:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 12}), (p:Plant {plant_id: 22}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-04T11:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 13}), (p:Plant {plant_id: 10}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-10T13:00:00'), quantity: 2}]->(p);
MATCH (u:User {user_id: 14}), (p:Plant {plant_id: 23}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-03-20T08:30:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 14}), (p:Plant {plant_id: 31}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-01T08:00:00'), quantity: 3}]->(p);
MATCH (u:User {user_id: 15}), (p:Plant {plant_id: 27}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-05T11:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 16}), (p:Plant {plant_id: 1})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-06T10:00:00'), quantity: 2}]->(p);
MATCH (u:User {user_id: 17}), (p:Plant {plant_id: 15}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-09T15:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 18}), (p:Plant {plant_id: 34}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-03T11:00:00'), quantity: 2}]->(p);
MATCH (u:User {user_id: 19}), (p:Plant {plant_id: 1})  CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-08T10:00:00'), quantity: 1}]->(p);
MATCH (u:User {user_id: 20}), (p:Plant {plant_id: 20}) CREATE (u)-[:PURCHASED {timestamp: datetime('2026-04-07T09:00:00'), quantity: 1}]->(p);


// ----------------------------------------------------------
//  User → PlantCategory  LIKED
//  Valuable cold-start signal — "I generally like succulents"
// ----------------------------------------------------------
MATCH (u:User {user_id: 1}),  (c:PlantCategory {cat_id: 2})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-10T10:00:00')}]->(c);
MATCH (u:User {user_id: 1}),  (c:PlantCategory {cat_id: 7})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-10T10:01:00')}]->(c);
MATCH (u:User {user_id: 2}),  (c:PlantCategory {cat_id: 3})  CREATE (u)-[:LIKED {timestamp: datetime('2026-02-14T09:00:00')}]->(c);
MATCH (u:User {user_id: 3}),  (c:PlantCategory {cat_id: 1})  CREATE (u)-[:LIKED {timestamp: datetime('2026-02-01T11:00:00')}]->(c);
MATCH (u:User {user_id: 4}),  (c:PlantCategory {cat_id: 6})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-05T14:00:00')}]->(c);
MATCH (u:User {user_id: 5}),  (c:PlantCategory {cat_id: 15}) CREATE (u)-[:LIKED {timestamp: datetime('2026-02-20T16:00:00')}]->(c);
MATCH (u:User {user_id: 5}),  (c:PlantCategory {cat_id: 10}) CREATE (u)-[:LIKED {timestamp: datetime('2026-02-20T16:02:00')}]->(c);
MATCH (u:User {user_id: 6}),  (c:PlantCategory {cat_id: 4})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-20T10:00:00')}]->(c);
MATCH (u:User {user_id: 7}),  (c:PlantCategory {cat_id: 2})  CREATE (u)-[:LIKED {timestamp: datetime('2026-02-25T12:00:00')}]->(c);
MATCH (u:User {user_id: 8}),  (c:PlantCategory {cat_id: 5})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-15T09:00:00')}]->(c);
MATCH (u:User {user_id: 9}),  (c:PlantCategory {cat_id: 12}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T15:00:00')}]->(c);
MATCH (u:User {user_id: 9}),  (c:PlantCategory {cat_id: 11}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T15:02:00')}]->(c);
MATCH (u:User {user_id: 10}), (c:PlantCategory {cat_id: 14}) CREATE (u)-[:LIKED {timestamp: datetime('2026-02-10T10:00:00')}]->(c);
MATCH (u:User {user_id: 10}), (c:PlantCategory {cat_id: 5})  CREATE (u)-[:LIKED {timestamp: datetime('2026-02-10T10:02:00')}]->(c);
MATCH (u:User {user_id: 11}), (c:PlantCategory {cat_id: 4})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-10T09:00:00')}]->(c);
MATCH (u:User {user_id: 12}), (c:PlantCategory {cat_id: 2})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-22T11:00:00')}]->(c);
MATCH (u:User {user_id: 13}), (c:PlantCategory {cat_id: 7})  CREATE (u)-[:LIKED {timestamp: datetime('2026-02-18T09:00:00')}]->(c);
MATCH (u:User {user_id: 14}), (c:PlantCategory {cat_id: 3})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-05T08:00:00')}]->(c);
MATCH (u:User {user_id: 15}), (c:PlantCategory {cat_id: 10}) CREATE (u)-[:LIKED {timestamp: datetime('2026-02-05T10:00:00')}]->(c);
MATCH (u:User {user_id: 16}), (c:PlantCategory {cat_id: 13}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-18T11:00:00')}]->(c);
MATCH (u:User {user_id: 17}), (c:PlantCategory {cat_id: 2})  CREATE (u)-[:LIKED {timestamp: datetime('2026-02-22T10:00:00')}]->(c);
MATCH (u:User {user_id: 18}), (c:PlantCategory {cat_id: 9})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-08T10:00:00')}]->(c);
MATCH (u:User {user_id: 19}), (c:PlantCategory {cat_id: 1})  CREATE (u)-[:LIKED {timestamp: datetime('2026-02-15T11:00:00')}]->(c);
MATCH (u:User {user_id: 20}), (c:PlantCategory {cat_id: 4})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-02T09:00:00')}]->(c);
MATCH (u:User {user_id: 20}), (c:PlantCategory {cat_id: 7})  CREATE (u)-[:LIKED {timestamp: datetime('2026-03-02T09:02:00')}]->(c);


// ----------------------------------------------------------
//  User → Location  LIKED
//  "I shop at / prefer stores near this location"
// ----------------------------------------------------------
MATCH (u:User {user_id: 1}),  (l:Location {location_id: 1}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 2}),  (l:Location {location_id: 3}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 2}),  (l:Location {location_id: 4}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:01:00')}]->(l);
MATCH (u:User {user_id: 3}),  (l:Location {location_id: 5}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 4}),  (l:Location {location_id: 6}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 5}),  (l:Location {location_id: 1}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 6}),  (l:Location {location_id: 1}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 7}),  (l:Location {location_id: 2}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 8}),  (l:Location {location_id: 8}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 9}),  (l:Location {location_id: 3}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 10}), (l:Location {location_id: 8}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 11}), (l:Location {location_id: 1}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 12}), (l:Location {location_id: 1}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 12}), (l:Location {location_id: 4}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:01:00')}]->(l);
MATCH (u:User {user_id: 13}), (l:Location {location_id: 2}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 14}), (l:Location {location_id: 3}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 15}), (l:Location {location_id: 2}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 16}), (l:Location {location_id: 1}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 17}), (l:Location {location_id: 3}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 18}), (l:Location {location_id: 4}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 19}), (l:Location {location_id: 6}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);
MATCH (u:User {user_id: 20}), (l:Location {location_id: 1}) CREATE (u)-[:LIKED {timestamp: datetime('2026-03-01T10:00:00')}]->(l);


// ----------------------------------------------------------
//  User → Search  SEARCHED
//  Dead-end nodes hanging off User — correlated to interactions
//  by timestamp proximity, not explicit edges.
//  category_filter is a cat_id or null.
// ----------------------------------------------------------
MATCH (u:User {user_id: 1})  CREATE (u)-[:SEARCHED]->(:Search {query: 'monstera',          min_price: null, max_price: null, category_filter: 2,    timestamp: datetime('2026-02-10T09:58:00')});
MATCH (u:User {user_id: 1})  CREATE (u)-[:SEARCHED]->(:Search {query: 'air purifying plants', min_price: 10, max_price: 50,  category_filter: 7,    timestamp: datetime('2026-03-05T09:08:00')});
MATCH (u:User {user_id: 2})  CREATE (u)-[:SEARCHED]->(:Search {query: 'fresh herbs indoor',  min_price: null, max_price: 20, category_filter: 3,   timestamp: datetime('2026-01-15T08:28:00')});
MATCH (u:User {user_id: 2})  CREATE (u)-[:SEARCHED]->(:Search {query: 'rosemary',             min_price: 5,   max_price: 15,  category_filter: 3,   timestamp: datetime('2026-01-20T08:58:00')});
MATCH (u:User {user_id: 3})  CREATE (u)-[:SEARCHED]->(:Search {query: 'small succulents',     min_price: null, max_price: 30, category_filter: 1,   timestamp: datetime('2026-01-30T09:58:00')});
MATCH (u:User {user_id: 4})  CREATE (u)-[:SEARCHED]->(:Search {query: 'flowering indoor plant', min_price: 15, max_price: 80, category_filter: 6,  timestamp: datetime('2026-02-05T10:58:00')});
MATCH (u:User {user_id: 4})  CREATE (u)-[:SEARCHED]->(:Search {query: 'orchid',               min_price: 20,  max_price: 60,  category_filter: 6,   timestamp: datetime('2026-03-01T08:58:00')});
MATCH (u:User {user_id: 5})  CREATE (u)-[:SEARCHED]->(:Search {query: 'bonsai tree beginner', min_price: null, max_price: 100, category_filter: 10, timestamp: datetime('2026-01-10T07:58:00')});
MATCH (u:User {user_id: 5})  CREATE (u)-[:SEARCHED]->(:Search {query: 'venus flytrap',        min_price: null, max_price: null, category_filter: 15, timestamp: datetime('2026-03-03T15:58:00')});
MATCH (u:User {user_id: 6})  CREATE (u)-[:SEARCHED]->(:Search {query: 'low light office plant', min_price: 10, max_price: 60, category_filter: 4,  timestamp: datetime('2026-02-18T09:58:00')});
MATCH (u:User {user_id: 7})  CREATE (u)-[:SEARCHED]->(:Search {query: 'tropical plant large',  min_price: 25, max_price: 150, category_filter: 2,  timestamp: datetime('2026-02-12T10:58:00')});
MATCH (u:User {user_id: 8})  CREATE (u)-[:SEARCHED]->(:Search {query: 'outdoor garden flowers', min_price: 5, max_price: 40,  category_filter: 5,  timestamp: datetime('2026-02-25T13:58:00')});
MATCH (u:User {user_id: 9})  CREATE (u)-[:SEARCHED]->(:Search {query: 'palm tree indoor',       min_price: 20, max_price: 120, category_filter: 12, timestamp: datetime('2026-02-15T14:58:00')});
MATCH (u:User {user_id: 10}) CREATE (u)-[:SEARCHED]->(:Search {query: 'dwarf fruit tree balcony', min_price: 30, max_price: 200, category_filter: 14, timestamp: datetime('2026-01-25T10:58:00')});
MATCH (u:User {user_id: 11}) CREATE (u)-[:SEARCHED]->(:Search {query: 'snake plant',             min_price: null, max_price: 40, category_filter: 4, timestamp: datetime('2026-02-28T08:58:00')});
MATCH (u:User {user_id: 12}) CREATE (u)-[:SEARCHED]->(:Search {query: 'fiddle leaf fig',         min_price: 40, max_price: 100, category_filter: 2, timestamp: datetime('2026-03-01T13:58:00')});
MATCH (u:User {user_id: 13}) CREATE (u)-[:SEARCHED]->(:Search {query: 'peace lily air purifier', min_price: 15, max_price: 50, category_filter: 7, timestamp: datetime('2026-02-01T08:58:00')});
MATCH (u:User {user_id: 14}) CREATE (u)-[:SEARCHED]->(:Search {query: 'kitchen herbs growing kit', min_price: 5, max_price: 30, category_filter: 3, timestamp: datetime('2026-03-12T07:58:00')});
MATCH (u:User {user_id: 15}) CREATE (u)-[:SEARCHED]->(:Search {query: 'bonsai',                  min_price: 50, max_price: 250, category_filter: 10, timestamp: datetime('2026-01-20T09:58:00')});
MATCH (u:User {user_id: 16}) CREATE (u)-[:SEARCHED]->(:Search {query: 'cactus collection',       min_price: null, max_price: 50, category_filter: 13, timestamp: datetime('2026-02-18T11:58:00')});
MATCH (u:User {user_id: 17}) CREATE (u)-[:SEARCHED]->(:Search {query: 'monstera deliciosa',      min_price: 20, max_price: 80,  category_filter: 2, timestamp: datetime('2026-02-10T09:58:00')});
MATCH (u:User {user_id: 18}) CREATE (u)-[:SEARCHED]->(:Search {query: 'aquatic plants pond',     min_price: null, max_price: 30, category_filter: 9, timestamp: datetime('2026-03-10T09:58:00')});
MATCH (u:User {user_id: 19}) CREATE (u)-[:SEARCHED]->(:Search {query: 'echeveria succulent',     min_price: 5,  max_price: 25,  category_filter: 1, timestamp: datetime('2026-02-20T09:58:00')});
MATCH (u:User {user_id: 20}) CREATE (u)-[:SEARCHED]->(:Search {query: 'easy indoor plant beginner', min_price: 10, max_price: 60, category_filter: 4, timestamp: datetime('2026-03-02T08:58:00')});
