CREATE (:User {user_id: 1, user_name: 'Ana'});
CREATE (:User {user_id: 2, user_name: 'Marko'});
CREATE (:User {user_id: 3, user_name: 'Ivana'});
CREATE (:User {user_id: 4, user_name: 'Nikola'});
CREATE (:User {user_id: 5, user_name: 'Jelena'});

CREATE (:PlantCategory {cat_id: 10, cat_name: 'Succulents'});
CREATE (:PlantCategory {cat_id: 11, cat_name: 'Tropical'});
CREATE (:PlantCategory {cat_id: 12, cat_name: 'Herbs'});
CREATE (:PlantCategory {cat_id: 13, cat_name: 'Indoor'});
CREATE (:PlantCategory {cat_id: 14, cat_name: 'Outdoor'});

CREATE (:Plant {plt_id: 100, plt_name: 'Aloe Vera'});
CREATE (:Plant {plt_id: 101, plt_name: 'Monstera'});
CREATE (:Plant {plt_id: 102, plt_name: 'Basil'});
CREATE (:Plant {plt_id: 103, plt_name: 'Lavender'});
CREATE (:Plant {plt_id: 104, plt_name: 'Snake Plant'});
CREATE (:Plant {plt_id: 105, plt_name: 'Ficus'});
CREATE (:Plant {plt_id: 106, plt_name: 'Mint'});
CREATE (:Plant {plt_id: 107, plt_name: 'Cactus'});

MATCH (p:Plant {plt_id: 100}), (c:PlantCategory {cat_id: 10}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 101}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 102}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 103}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 104}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 105}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 106}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 107}), (c:PlantCategory {cat_id: 10}) CREATE (p)-[:IN_CATEGORY]->(c);

CREATE (:UserPreferenceGoal {goal_id: 201, goal_name: 'Air Purification'});
CREATE (:UserPreferenceGoal {goal_id: 202, goal_name: 'Decoration'});
CREATE (:UserPreferenceGoal {goal_id: 203, goal_name: 'Cooking'});
CREATE (:UserPreferenceGoal {goal_id: 204, goal_name: 'Relaxation'});
CREATE (:UserPreferenceGoal {goal_id: 205, goal_name: 'Low Maintenance'});

CREATE (:UserPreference {user_pref_id: 301, user_pref_budget_min: 10, user_pref_budget_max: 50});
CREATE (:UserPreference {user_pref_id: 302, user_pref_budget_min: 20, user_pref_budget_max: 100});
CREATE (:UserPreference {user_pref_id: 303, user_pref_budget_min: 5, user_pref_budget_max: 30});
CREATE (:UserPreference {user_pref_id: 304, user_pref_budget_min: 15, user_pref_budget_max: 80});
CREATE (:UserPreference {user_pref_id: 305, user_pref_budget_min: 25, user_pref_budget_max: 200});

MATCH (u:User {user_id: 1}), (p:UserPreference {user_pref_id: 301}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 2}), (p:UserPreference {user_pref_id: 302}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 3}), (p:UserPreference {user_pref_id: 303}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 4}), (p:UserPreference {user_pref_id: 304}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 5}), (p:UserPreference {user_pref_id: 305}) CREATE (u)-[:HAS_PREFERENCE]->(p);

MATCH (p:UserPreference {user_pref_id: 301}), (g:UserPreferenceGoal {goal_id: 201}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 302}), (g:UserPreferenceGoal {goal_id: 202}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 303}), (g:UserPreferenceGoal {goal_id: 203}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 304}), (g:UserPreferenceGoal {goal_id: 204}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 305}), (g:UserPreferenceGoal {goal_id: 205}) CREATE (p)-[:HAS_GOAL]->(g);

CREATE (:InteractionType {int_type_id: 401, int_type_name: 'View'});
CREATE (:InteractionType {int_type_id: 402, int_type_name: 'Like'});
CREATE (:InteractionType {int_type_id: 403, int_type_name: 'Purchase'});
CREATE (:InteractionType {int_type_id: 404, int_type_name: 'Share'});
CREATE (:InteractionType {int_type_id: 405, int_type_name: 'Save'});

CREATE (:Interaction {int_id: 500, int_timestamp: datetime('2026-04-10T10:00:00')});
CREATE (:Interaction {int_id: 501, int_timestamp: datetime('2026-04-10T10:05:00')});
CREATE (:Interaction {int_id: 502, int_timestamp: datetime('2026-04-10T10:10:00')});
CREATE (:Interaction {int_id: 503, int_timestamp: datetime('2026-04-10T10:15:00')});
CREATE (:Interaction {int_id: 504, int_timestamp: datetime('2026-04-10T10:20:00')});

MATCH (u:User {user_id: 1}), (i:Interaction {int_id: 500}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 2}), (i:Interaction {int_id: 501}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 3}), (i:Interaction {int_id: 502}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 4}), (i:Interaction {int_id: 503}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 5}), (i:Interaction {int_id: 504}) CREATE (u)-[:MADE]->(i);

MATCH (i:Interaction {int_id: 500}), (p:Plant {plt_id: 100}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 501}), (p:Plant {plt_id: 101}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 502}), (p:Plant {plt_id: 102}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 503}), (p:Plant {plt_id: 103}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 504}), (p:Plant {plt_id: 104}) CREATE (i)-[:ABOUT]->(p);

MATCH (i:Interaction {int_id: 500}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 501}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 502}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 503}), (t:InteractionType {int_type_id: 404}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 504}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);

MATCH (p:Plant {plt_id: 100}), (up:UserPreference {user_pref_id: 301}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 101}), (up:UserPreference {user_pref_id: 302}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 102}), (up:UserPreference {user_pref_id: 303}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 103}), (up:UserPreference {user_pref_id: 304}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 104}), (up:UserPreference {user_pref_id: 305}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);

MATCH (c:PlantCategory {cat_id: 10}), (up:UserPreference {user_pref_id: 301}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 11}), (up:UserPreference {user_pref_id: 302}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 12}), (up:UserPreference {user_pref_id: 303}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 13}), (up:UserPreference {user_pref_id: 304}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 14}), (up:UserPreference {user_pref_id: 305}) CREATE (c)-[:HAS_PREFERENCE]->(up);