// ----------------------------------------------------------
//  USERS (20 users)
//   - Stores only ids, other DB stores the rest.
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
//  PLANT CATEGORIES (15 categories)
//   - Should category data be stored in rel db and only ids
//     or names duplicated here and as params of plant?
// ----------------------------------------------------------
CREATE (:PlantCategory {cat_id: 10, cat_name: 'Succulents',    cat_description: 'Drought-tolerant plants that store water in leaves or stems'});
CREATE (:PlantCategory {cat_id: 11, cat_name: 'Tropical',      cat_description: 'Lush plants native to tropical climates, prefer humidity'});
CREATE (:PlantCategory {cat_id: 12, cat_name: 'Herbs',         cat_description: 'Culinary and medicinal herbs for kitchen or garden use'});
CREATE (:PlantCategory {cat_id: 13, cat_name: 'Indoor',        cat_description: 'Plants well-suited to low-light indoor environments'});
CREATE (:PlantCategory {cat_id: 14, cat_name: 'Outdoor',       cat_description: 'Hardy plants ideal for garden beds or patios'});
CREATE (:PlantCategory {cat_id: 15, cat_name: 'Flowering',     cat_description: 'Plants grown primarily for their blooms'});
CREATE (:PlantCategory {cat_id: 16, cat_name: 'Air Purifying', cat_description: 'Proven to filter common airborne toxins indoors'});
CREATE (:PlantCategory {cat_id: 17, cat_name: 'Climbing',      cat_description: 'Vining plants that grow upward on supports or walls'});
CREATE (:PlantCategory {cat_id: 18, cat_name: 'Aquatic',       cat_description: 'Plants that grow in or near water'});
CREATE (:PlantCategory {cat_id: 19, cat_name: 'Bonsai',        cat_description: 'Miniature trees cultivated in containers'});
CREATE (:PlantCategory {cat_id: 20, cat_name: 'Ferns',         cat_description: 'Shade-loving, high-humidity non-flowering plants'});
CREATE (:PlantCategory {cat_id: 21, cat_name: 'Palms',         cat_description: 'Tropical and subtropical palms for indoor or outdoor use'});
CREATE (:PlantCategory {cat_id: 22, cat_name: 'Cacti',         cat_description: 'Desert cacti with striking forms, minimal watering required'});
CREATE (:PlantCategory {cat_id: 23, cat_name: 'Fruit Trees',   cat_description: 'Compact fruit-bearing trees for balcony or garden'});
CREATE (:PlantCategory {cat_id: 24, cat_name: 'Carnivorous',   cat_description: 'Insect-eating plants for curious hobbyists'});

// ----------------------------------------------------------
//  PLANTS (35 plants)
// ----------------------------------------------------------
CREATE (:Plant {plt_id: 100, plt_name: 'Aloe Vera',            plt_light: 'bright indirect', plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 12.99,  plt_height_cm: 40});
CREATE (:Plant {plt_id: 101, plt_name: 'Monstera Deliciosa',   plt_light: 'indirect',        plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 34.99,  plt_height_cm: 150});
CREATE (:Plant {plt_id: 102, plt_name: 'Basil',                plt_light: 'full sun',        plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 4.99,   plt_height_cm: 30});
CREATE (:Plant {plt_id: 103, plt_name: 'Lavender',             plt_light: 'full sun',        plt_water: 'low',     plt_difficulty: 'medium', plt_price: 8.99,   plt_height_cm: 60});
CREATE (:Plant {plt_id: 104, plt_name: 'Snake Plant',          plt_light: 'low to indirect', plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 19.99,  plt_height_cm: 80});
CREATE (:Plant {plt_id: 105, plt_name: 'Ficus Lyrata',         plt_light: 'bright indirect', plt_water: 'medium',  plt_difficulty: 'hard',   plt_price: 59.99,  plt_height_cm: 180});
CREATE (:Plant {plt_id: 106, plt_name: 'Mint',                 plt_light: 'indirect',        plt_water: 'high',    plt_difficulty: 'easy',   plt_price: 3.99,   plt_height_cm: 25});
CREATE (:Plant {plt_id: 107, plt_name: 'Cactus (Golden Barrel)', plt_light: 'full sun',      plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 14.99,  plt_height_cm: 35});
CREATE (:Plant {plt_id: 108, plt_name: 'Peace Lily',           plt_light: 'low to indirect', plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 22.99,  plt_height_cm: 60});
CREATE (:Plant {plt_id: 109, plt_name: 'Pothos',               plt_light: 'low to indirect', plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 9.99,   plt_height_cm: 200});
CREATE (:Plant {plt_id: 110, plt_name: 'Rosemary',             plt_light: 'full sun',        plt_water: 'low',     plt_difficulty: 'medium', plt_price: 6.99,   plt_height_cm: 50});
CREATE (:Plant {plt_id: 111, plt_name: 'Orchid (Phalaenopsis)', plt_light: 'indirect',       plt_water: 'low',     plt_difficulty: 'medium', plt_price: 24.99,  plt_height_cm: 45});
CREATE (:Plant {plt_id: 112, plt_name: 'Spider Plant',         plt_light: 'indirect',        plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 11.99,  plt_height_cm: 35});
CREATE (:Plant {plt_id: 113, plt_name: 'ZZ Plant',             plt_light: 'low to indirect', plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 27.99,  plt_height_cm: 75});
CREATE (:Plant {plt_id: 114, plt_name: 'English Ivy',          plt_light: 'indirect',        plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 8.99,   plt_height_cm: 300});
CREATE (:Plant {plt_id: 115, plt_name: 'Boston Fern',          plt_light: 'indirect',        plt_water: 'high',    plt_difficulty: 'medium', plt_price: 16.99,  plt_height_cm: 50});
CREATE (:Plant {plt_id: 116, plt_name: 'Areca Palm',           plt_light: 'indirect',        plt_water: 'medium',  plt_difficulty: 'medium', plt_price: 39.99,  plt_height_cm: 200});
CREATE (:Plant {plt_id: 117, plt_name: 'Venus Flytrap',        plt_light: 'full sun',        plt_water: 'high',    plt_difficulty: 'hard',   plt_price: 12.99,  plt_height_cm: 15});
CREATE (:Plant {plt_id: 118, plt_name: 'Jade Plant',           plt_light: 'bright indirect', plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 15.99,  plt_height_cm: 90});
CREATE (:Plant {plt_id: 119, plt_name: 'Dracaena Marginata',   plt_light: 'indirect',        plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 29.99,  plt_height_cm: 180});
CREATE (:Plant {plt_id: 120, plt_name: 'Geranium',             plt_light: 'full sun',        plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 7.99,   plt_height_cm: 40});
CREATE (:Plant {plt_id: 121, plt_name: 'Rubber Tree',          plt_light: 'bright indirect', plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 32.99,  plt_height_cm: 200});
CREATE (:Plant {plt_id: 122, plt_name: 'Thyme',                plt_light: 'full sun',        plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 4.49,   plt_height_cm: 20});
CREATE (:Plant {plt_id: 123, plt_name: 'Bonsai Ficus',         plt_light: 'bright indirect', plt_water: 'medium',  plt_difficulty: 'hard',   plt_price: 89.99,  plt_height_cm: 30});
CREATE (:Plant {plt_id: 124, plt_name: 'Dwarf Lemon Tree',     plt_light: 'full sun',        plt_water: 'medium',  plt_difficulty: 'medium', plt_price: 49.99,  plt_height_cm: 120});
CREATE (:Plant {plt_id: 125, plt_name: 'Chinese Evergreen',    plt_light: 'low to indirect', plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 18.99,  plt_height_cm: 55});
CREATE (:Plant {plt_id: 126, plt_name: 'Wisteria',             plt_light: 'full sun',        plt_water: 'medium',  plt_difficulty: 'medium', plt_price: 22.99,  plt_height_cm: 1000});
CREATE (:Plant {plt_id: 127, plt_name: 'Hosta',                plt_light: 'shade',           plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 10.99,  plt_height_cm: 50});
CREATE (:Plant {plt_id: 128, plt_name: 'Echeveria',            plt_light: 'bright indirect', plt_water: 'low',     plt_difficulty: 'easy',   plt_price: 7.99,   plt_height_cm: 15});
CREATE (:Plant {plt_id: 129, plt_name: 'Philodendron Birkin',  plt_light: 'indirect',        plt_water: 'medium',  plt_difficulty: 'medium', plt_price: 26.99,  plt_height_cm: 60});
CREATE (:Plant {plt_id: 130, plt_name: 'Coriander',            plt_light: 'full sun',        plt_water: 'medium',  plt_difficulty: 'easy',   plt_price: 3.49,   plt_height_cm: 35});
CREATE (:Plant {plt_id: 131, plt_name: 'African Violet',       plt_light: 'indirect',        plt_water: 'medium',  plt_difficulty: 'medium', plt_price: 9.99,   plt_height_cm: 20});
CREATE (:Plant {plt_id: 132, plt_name: 'Pitcher Plant',        plt_light: 'bright indirect', plt_water: 'high',    plt_difficulty: 'hard',   plt_price: 17.99,  plt_height_cm: 30});
CREATE (:Plant {plt_id: 133, plt_name: 'Water Hyacinth',       plt_light: 'full sun',        plt_water: 'aquatic', plt_difficulty: 'easy',   plt_price: 6.99,   plt_height_cm: 30});
CREATE (:Plant {plt_id: 134, plt_name: 'Calathea Orbifolia',   plt_light: 'indirect',        plt_water: 'medium',  plt_difficulty: 'hard',   plt_price: 38.99,  plt_height_cm: 60});

// ----------------------------------------------------------
//  PLANT → CATEGORY  (many plants have 2-3 categories)
// ----------------------------------------------------------
MATCH (p:Plant {plt_id: 100}), (c:PlantCategory {cat_id: 10}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 100}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 101}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 101}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 102}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 103}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 103}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 104}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 104}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 105}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 105}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 106}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 107}), (c:PlantCategory {cat_id: 22}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 108}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 108}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 108}), (c:PlantCategory {cat_id: 15}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 109}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 109}), (c:PlantCategory {cat_id: 17}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 109}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 110}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 110}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 111}), (c:PlantCategory {cat_id: 15}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 111}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 112}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 112}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 113}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 114}), (c:PlantCategory {cat_id: 17}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 114}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 115}), (c:PlantCategory {cat_id: 20}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 115}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 116}), (c:PlantCategory {cat_id: 21}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 116}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 117}), (c:PlantCategory {cat_id: 24}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 118}), (c:PlantCategory {cat_id: 10}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 118}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 119}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 119}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 120}), (c:PlantCategory {cat_id: 15}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 120}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 121}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 121}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 122}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 122}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 123}), (c:PlantCategory {cat_id: 19}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 124}), (c:PlantCategory {cat_id: 23}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 124}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 125}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 125}), (c:PlantCategory {cat_id: 16}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 126}), (c:PlantCategory {cat_id: 17}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 126}), (c:PlantCategory {cat_id: 15}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 127}), (c:PlantCategory {cat_id: 14}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 128}), (c:PlantCategory {cat_id: 10}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 129}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 129}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 130}), (c:PlantCategory {cat_id: 12}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 131}), (c:PlantCategory {cat_id: 15}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 131}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 132}), (c:PlantCategory {cat_id: 24}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 133}), (c:PlantCategory {cat_id: 18}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 134}), (c:PlantCategory {cat_id: 11}) CREATE (p)-[:IN_CATEGORY]->(c);
MATCH (p:Plant {plt_id: 134}), (c:PlantCategory {cat_id: 13}) CREATE (p)-[:IN_CATEGORY]->(c);

// ----------------------------------------------------------
//  USER PREFERENCE GOALS (12 goals)
// ----------------------------------------------------------
CREATE (:UserPreferenceGoal {goal_id: 201, goal_name: 'Air Purification',   goal_description: 'Improve indoor air quality'});
CREATE (:UserPreferenceGoal {goal_id: 202, goal_name: 'Decoration',         goal_description: 'Beautify living or working spaces'});
CREATE (:UserPreferenceGoal {goal_id: 203, goal_name: 'Cooking',            goal_description: 'Grow herbs and edibles for culinary use'});
CREATE (:UserPreferenceGoal {goal_id: 204, goal_name: 'Relaxation',         goal_description: 'Create a calming, stress-reducing environment'});
CREATE (:UserPreferenceGoal {goal_id: 205, goal_name: 'Low Maintenance',    goal_description: 'Minimal time investment required'});
CREATE (:UserPreferenceGoal {goal_id: 206, goal_name: 'Child-Friendly',     goal_description: 'Non-toxic plants safe around children'});
CREATE (:UserPreferenceGoal {goal_id: 207, goal_name: 'Pet-Friendly',       goal_description: 'Non-toxic plants safe around pets'});
CREATE (:UserPreferenceGoal {goal_id: 208, goal_name: 'Balcony Garden',     goal_description: 'Suitable for small outdoor balcony spaces'});
CREATE (:UserPreferenceGoal {goal_id: 209, goal_name: 'Gifting',            goal_description: 'Attractive plants to give as gifts'});
CREATE (:UserPreferenceGoal {goal_id: 210, goal_name: 'Hobbyist',           goal_description: 'Enthusiast willing to care for demanding species'});
CREATE (:UserPreferenceGoal {goal_id: 211, goal_name: 'Office Plant',       goal_description: 'Thrives in office conditions with minimal light'});
CREATE (:UserPreferenceGoal {goal_id: 212, goal_name: 'Sustainable Living', goal_description: 'Grow own food and reduce environmental footprint'});

// ----------------------------------------------------------
//  USER PREFERENCES (20 preferences)
// ----------------------------------------------------------
CREATE (:UserPreference {user_pref_id: 301, user_pref_budget_min: 10,  user_pref_budget_max: 50,  user_pref_space: 'apartment', user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 302, user_pref_budget_min: 20,  user_pref_budget_max: 100, user_pref_space: 'house',     user_pref_experience: 'intermediate'});
CREATE (:UserPreference {user_pref_id: 303, user_pref_budget_min: 5,   user_pref_budget_max: 30,  user_pref_space: 'apartment', user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 304, user_pref_budget_min: 15,  user_pref_budget_max: 80,  user_pref_space: 'house',     user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 305, user_pref_budget_min: 25,  user_pref_budget_max: 200, user_pref_space: 'house',     user_pref_experience: 'expert'});
CREATE (:UserPreference {user_pref_id: 306, user_pref_budget_min: 10,  user_pref_budget_max: 60,  user_pref_space: 'office',    user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 307, user_pref_budget_min: 30,  user_pref_budget_max: 150, user_pref_space: 'house',     user_pref_experience: 'intermediate'});
CREATE (:UserPreference {user_pref_id: 308, user_pref_budget_min: 5,   user_pref_budget_max: 25,  user_pref_space: 'apartment', user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 309, user_pref_budget_min: 20,  user_pref_budget_max: 120, user_pref_space: 'apartment', user_pref_experience: 'intermediate'});
CREATE (:UserPreference {user_pref_id: 310, user_pref_budget_min: 50,  user_pref_budget_max: 300, user_pref_space: 'garden',    user_pref_experience: 'expert'});
CREATE (:UserPreference {user_pref_id: 311, user_pref_budget_min: 10,  user_pref_budget_max: 40,  user_pref_space: 'apartment', user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 312, user_pref_budget_min: 15,  user_pref_budget_max: 70,  user_pref_space: 'office',    user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 313, user_pref_budget_min: 20,  user_pref_budget_max: 90,  user_pref_space: 'apartment', user_pref_experience: 'intermediate'});
CREATE (:UserPreference {user_pref_id: 314, user_pref_budget_min: 5,   user_pref_budget_max: 35,  user_pref_space: 'balcony',   user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 315, user_pref_budget_min: 40,  user_pref_budget_max: 250, user_pref_space: 'garden',    user_pref_experience: 'expert'});
CREATE (:UserPreference {user_pref_id: 316, user_pref_budget_min: 10,  user_pref_budget_max: 55,  user_pref_space: 'apartment', user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 317, user_pref_budget_min: 25,  user_pref_budget_max: 110, user_pref_space: 'house',     user_pref_experience: 'intermediate'});
CREATE (:UserPreference {user_pref_id: 318, user_pref_budget_min: 15,  user_pref_budget_max: 75,  user_pref_space: 'apartment', user_pref_experience: 'intermediate'});
CREATE (:UserPreference {user_pref_id: 319, user_pref_budget_min: 10,  user_pref_budget_max: 45,  user_pref_space: 'balcony',   user_pref_experience: 'beginner'});
CREATE (:UserPreference {user_pref_id: 320, user_pref_budget_min: 30,  user_pref_budget_max: 160, user_pref_space: 'garden',    user_pref_experience: 'intermediate'});

// ----------------------------------------------------------
//  USER → PREFERENCE
// ----------------------------------------------------------
MATCH (u:User {user_id: 1}),  (p:UserPreference {user_pref_id: 301}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 2}),  (p:UserPreference {user_pref_id: 302}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 3}),  (p:UserPreference {user_pref_id: 303}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 4}),  (p:UserPreference {user_pref_id: 304}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 5}),  (p:UserPreference {user_pref_id: 305}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 6}),  (p:UserPreference {user_pref_id: 306}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 7}),  (p:UserPreference {user_pref_id: 307}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 8}),  (p:UserPreference {user_pref_id: 308}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 9}),  (p:UserPreference {user_pref_id: 309}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 10}), (p:UserPreference {user_pref_id: 310}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 11}), (p:UserPreference {user_pref_id: 311}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 12}), (p:UserPreference {user_pref_id: 312}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 13}), (p:UserPreference {user_pref_id: 313}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 14}), (p:UserPreference {user_pref_id: 314}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 15}), (p:UserPreference {user_pref_id: 315}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 16}), (p:UserPreference {user_pref_id: 316}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 17}), (p:UserPreference {user_pref_id: 317}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 18}), (p:UserPreference {user_pref_id: 318}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 19}), (p:UserPreference {user_pref_id: 319}) CREATE (u)-[:HAS_PREFERENCE]->(p);
MATCH (u:User {user_id: 20}), (p:UserPreference {user_pref_id: 320}) CREATE (u)-[:HAS_PREFERENCE]->(p);

// ----------------------------------------------------------
//  PREFERENCE → GOALS  (most users have 1-3 goals)
// ----------------------------------------------------------
MATCH (p:UserPreference {user_pref_id: 301}), (g:UserPreferenceGoal {goal_id: 201}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 301}), (g:UserPreferenceGoal {goal_id: 211}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 302}), (g:UserPreferenceGoal {goal_id: 202}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 302}), (g:UserPreferenceGoal {goal_id: 209}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 303}), (g:UserPreferenceGoal {goal_id: 203}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 303}), (g:UserPreferenceGoal {goal_id: 212}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 304}), (g:UserPreferenceGoal {goal_id: 204}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 304}), (g:UserPreferenceGoal {goal_id: 207}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 305}), (g:UserPreferenceGoal {goal_id: 205}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 305}), (g:UserPreferenceGoal {goal_id: 210}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 306}), (g:UserPreferenceGoal {goal_id: 205}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 306}), (g:UserPreferenceGoal {goal_id: 211}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 307}), (g:UserPreferenceGoal {goal_id: 202}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 307}), (g:UserPreferenceGoal {goal_id: 204}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 307}), (g:UserPreferenceGoal {goal_id: 209}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 308}), (g:UserPreferenceGoal {goal_id: 206}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 308}), (g:UserPreferenceGoal {goal_id: 207}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 309}), (g:UserPreferenceGoal {goal_id: 201}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 309}), (g:UserPreferenceGoal {goal_id: 202}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 310}), (g:UserPreferenceGoal {goal_id: 210}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 310}), (g:UserPreferenceGoal {goal_id: 212}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 311}), (g:UserPreferenceGoal {goal_id: 205}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 312}), (g:UserPreferenceGoal {goal_id: 211}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 313}), (g:UserPreferenceGoal {goal_id: 202}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 313}), (g:UserPreferenceGoal {goal_id: 209}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 314}), (g:UserPreferenceGoal {goal_id: 208}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 314}), (g:UserPreferenceGoal {goal_id: 203}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 315}), (g:UserPreferenceGoal {goal_id: 210}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 315}), (g:UserPreferenceGoal {goal_id: 212}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 316}), (g:UserPreferenceGoal {goal_id: 201}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 316}), (g:UserPreferenceGoal {goal_id: 205}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 317}), (g:UserPreferenceGoal {goal_id: 202}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 317}), (g:UserPreferenceGoal {goal_id: 204}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 318}), (g:UserPreferenceGoal {goal_id: 201}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 318}), (g:UserPreferenceGoal {goal_id: 206}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 319}), (g:UserPreferenceGoal {goal_id: 208}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 319}), (g:UserPreferenceGoal {goal_id: 205}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 320}), (g:UserPreferenceGoal {goal_id: 212}) CREATE (p)-[:HAS_GOAL]->(g);
MATCH (p:UserPreference {user_pref_id: 320}), (g:UserPreferenceGoal {goal_id: 208}) CREATE (p)-[:HAS_GOAL]->(g);

// ----------------------------------------------------------
//  INTERACTION TYPES (10 types with engagement weights)
// ----------------------------------------------------------
CREATE (:InteractionType {int_type_id: 401, int_type_name: 'View',             int_type_weight: 1});
CREATE (:InteractionType {int_type_id: 402, int_type_name: 'Like',             int_type_weight: 3});
CREATE (:InteractionType {int_type_id: 403, int_type_name: 'Purchase',         int_type_weight: 10});
CREATE (:InteractionType {int_type_id: 404, int_type_name: 'Share',            int_type_weight: 5});
CREATE (:InteractionType {int_type_id: 405, int_type_name: 'Save',             int_type_weight: 4});
CREATE (:InteractionType {int_type_id: 406, int_type_name: 'Add to Cart',      int_type_weight: 7});
CREATE (:InteractionType {int_type_id: 407, int_type_name: 'Write Review',     int_type_weight: 8});
CREATE (:InteractionType {int_type_id: 408, int_type_name: 'Ask Question',     int_type_weight: 2});
CREATE (:InteractionType {int_type_id: 409, int_type_name: 'Compare',          int_type_weight: 2});
CREATE (:InteractionType {int_type_id: 410, int_type_name: 'Remove from Cart', int_type_weight: -3});

// ----------------------------------------------------------
//  INTERACTIONS (60 interactions across March-April 2026)
// ----------------------------------------------------------
CREATE (:Interaction {int_id: 500, int_timestamp: datetime('2026-03-01T09:12:00'), int_session_id: 'sess-001', int_rating: null});
CREATE (:Interaction {int_id: 501, int_timestamp: datetime('2026-03-01T09:18:00'), int_session_id: 'sess-001', int_rating: null});
CREATE (:Interaction {int_id: 502, int_timestamp: datetime('2026-03-01T10:05:00'), int_session_id: 'sess-002', int_rating: null});
CREATE (:Interaction {int_id: 503, int_timestamp: datetime('2026-03-01T11:30:00'), int_session_id: 'sess-003', int_rating: null});
CREATE (:Interaction {int_id: 504, int_timestamp: datetime('2026-03-01T14:22:00'), int_session_id: 'sess-004', int_rating: null});
CREATE (:Interaction {int_id: 505, int_timestamp: datetime('2026-03-02T08:45:00'), int_session_id: 'sess-005', int_rating: null});
CREATE (:Interaction {int_id: 506, int_timestamp: datetime('2026-03-02T09:00:00'), int_session_id: 'sess-005', int_rating: null});
CREATE (:Interaction {int_id: 507, int_timestamp: datetime('2026-03-02T09:10:00'), int_session_id: 'sess-005', int_rating: 5});
CREATE (:Interaction {int_id: 508, int_timestamp: datetime('2026-03-02T15:00:00'), int_session_id: 'sess-006', int_rating: null});
CREATE (:Interaction {int_id: 509, int_timestamp: datetime('2026-03-02T15:10:00'), int_session_id: 'sess-006', int_rating: 4});
CREATE (:Interaction {int_id: 510, int_timestamp: datetime('2026-03-03T10:20:00'), int_session_id: 'sess-007', int_rating: null});
CREATE (:Interaction {int_id: 511, int_timestamp: datetime('2026-03-03T10:30:00'), int_session_id: 'sess-007', int_rating: null});
CREATE (:Interaction {int_id: 512, int_timestamp: datetime('2026-03-03T11:00:00'), int_session_id: 'sess-008', int_rating: null});
CREATE (:Interaction {int_id: 513, int_timestamp: datetime('2026-03-04T07:50:00'), int_session_id: 'sess-009', int_rating: null});
CREATE (:Interaction {int_id: 514, int_timestamp: datetime('2026-03-04T08:05:00'), int_session_id: 'sess-009', int_rating: 5});
CREATE (:Interaction {int_id: 515, int_timestamp: datetime('2026-03-04T08:10:00'), int_session_id: 'sess-009', int_rating: null});
CREATE (:Interaction {int_id: 516, int_timestamp: datetime('2026-03-04T18:30:00'), int_session_id: 'sess-010', int_rating: null});
CREATE (:Interaction {int_id: 517, int_timestamp: datetime('2026-03-04T18:45:00'), int_session_id: 'sess-010', int_rating: null});
CREATE (:Interaction {int_id: 518, int_timestamp: datetime('2026-03-05T12:00:00'), int_session_id: 'sess-011', int_rating: 3});
CREATE (:Interaction {int_id: 519, int_timestamp: datetime('2026-03-05T12:20:00'), int_session_id: 'sess-011', int_rating: null});
CREATE (:Interaction {int_id: 520, int_timestamp: datetime('2026-03-06T09:30:00'), int_session_id: 'sess-012', int_rating: null});
CREATE (:Interaction {int_id: 521, int_timestamp: datetime('2026-03-06T09:45:00'), int_session_id: 'sess-012', int_rating: null});
CREATE (:Interaction {int_id: 522, int_timestamp: datetime('2026-03-06T10:00:00'), int_session_id: 'sess-012', int_rating: 4});
CREATE (:Interaction {int_id: 523, int_timestamp: datetime('2026-03-07T14:00:00'), int_session_id: 'sess-013', int_rating: null});
CREATE (:Interaction {int_id: 524, int_timestamp: datetime('2026-03-07T14:15:00'), int_session_id: 'sess-013', int_rating: null});
CREATE (:Interaction {int_id: 525, int_timestamp: datetime('2026-03-08T11:00:00'), int_session_id: 'sess-014', int_rating: 5});
CREATE (:Interaction {int_id: 526, int_timestamp: datetime('2026-03-08T11:05:00'), int_session_id: 'sess-014', int_rating: null});
CREATE (:Interaction {int_id: 527, int_timestamp: datetime('2026-03-08T20:00:00'), int_session_id: 'sess-015', int_rating: null});
CREATE (:Interaction {int_id: 528, int_timestamp: datetime('2026-03-09T09:00:00'), int_session_id: 'sess-016', int_rating: null});
CREATE (:Interaction {int_id: 529, int_timestamp: datetime('2026-03-09T09:10:00'), int_session_id: 'sess-016', int_rating: 4});
CREATE (:Interaction {int_id: 530, int_timestamp: datetime('2026-03-09T16:00:00'), int_session_id: 'sess-017', int_rating: null});
CREATE (:Interaction {int_id: 531, int_timestamp: datetime('2026-03-10T08:00:00'), int_session_id: 'sess-018', int_rating: null});
CREATE (:Interaction {int_id: 532, int_timestamp: datetime('2026-03-10T08:20:00'), int_session_id: 'sess-018', int_rating: null});
CREATE (:Interaction {int_id: 533, int_timestamp: datetime('2026-03-10T08:25:00'), int_session_id: 'sess-018', int_rating: 5});
CREATE (:Interaction {int_id: 534, int_timestamp: datetime('2026-03-11T10:00:00'), int_session_id: 'sess-019', int_rating: null});
CREATE (:Interaction {int_id: 535, int_timestamp: datetime('2026-03-11T10:05:00'), int_session_id: 'sess-019', int_rating: null});
CREATE (:Interaction {int_id: 536, int_timestamp: datetime('2026-03-12T13:00:00'), int_session_id: 'sess-020', int_rating: null});
CREATE (:Interaction {int_id: 537, int_timestamp: datetime('2026-03-12T13:20:00'), int_session_id: 'sess-020', int_rating: null});
CREATE (:Interaction {int_id: 538, int_timestamp: datetime('2026-03-13T09:00:00'), int_session_id: 'sess-021', int_rating: null});
CREATE (:Interaction {int_id: 539, int_timestamp: datetime('2026-03-13T09:30:00'), int_session_id: 'sess-021', int_rating: 3});
CREATE (:Interaction {int_id: 540, int_timestamp: datetime('2026-03-14T17:00:00'), int_session_id: 'sess-022', int_rating: null});
CREATE (:Interaction {int_id: 541, int_timestamp: datetime('2026-03-14T17:15:00'), int_session_id: 'sess-022', int_rating: null});
CREATE (:Interaction {int_id: 542, int_timestamp: datetime('2026-03-15T10:30:00'), int_session_id: 'sess-023', int_rating: null});
CREATE (:Interaction {int_id: 543, int_timestamp: datetime('2026-03-15T10:45:00'), int_session_id: 'sess-023', int_rating: 4});
CREATE (:Interaction {int_id: 544, int_timestamp: datetime('2026-03-16T11:00:00'), int_session_id: 'sess-024', int_rating: null});
CREATE (:Interaction {int_id: 545, int_timestamp: datetime('2026-03-16T11:20:00'), int_session_id: 'sess-024', int_rating: null});
CREATE (:Interaction {int_id: 546, int_timestamp: datetime('2026-03-17T08:00:00'), int_session_id: 'sess-025', int_rating: null});
CREATE (:Interaction {int_id: 547, int_timestamp: datetime('2026-03-17T08:15:00'), int_session_id: 'sess-025', int_rating: 5});
CREATE (:Interaction {int_id: 548, int_timestamp: datetime('2026-03-18T14:00:00'), int_session_id: 'sess-026', int_rating: null});
CREATE (:Interaction {int_id: 549, int_timestamp: datetime('2026-03-18T14:10:00'), int_session_id: 'sess-026', int_rating: null});
CREATE (:Interaction {int_id: 550, int_timestamp: datetime('2026-03-19T09:00:00'), int_session_id: 'sess-027', int_rating: null});
CREATE (:Interaction {int_id: 551, int_timestamp: datetime('2026-03-20T16:30:00'), int_session_id: 'sess-028', int_rating: null});
CREATE (:Interaction {int_id: 552, int_timestamp: datetime('2026-03-21T10:00:00'), int_session_id: 'sess-029', int_rating: 5});
CREATE (:Interaction {int_id: 553, int_timestamp: datetime('2026-03-22T11:00:00'), int_session_id: 'sess-030', int_rating: null});
CREATE (:Interaction {int_id: 554, int_timestamp: datetime('2026-03-23T09:15:00'), int_session_id: 'sess-031', int_rating: null});
CREATE (:Interaction {int_id: 555, int_timestamp: datetime('2026-03-23T09:25:00'), int_session_id: 'sess-031', int_rating: null});
CREATE (:Interaction {int_id: 556, int_timestamp: datetime('2026-03-24T14:00:00'), int_session_id: 'sess-032', int_rating: 4});
CREATE (:Interaction {int_id: 557, int_timestamp: datetime('2026-03-25T10:00:00'), int_session_id: 'sess-033', int_rating: null});
CREATE (:Interaction {int_id: 558, int_timestamp: datetime('2026-03-25T10:10:00'), int_session_id: 'sess-033', int_rating: null});
CREATE (:Interaction {int_id: 559, int_timestamp: datetime('2026-03-26T08:30:00'), int_session_id: 'sess-034', int_rating: null});

// ----------------------------------------------------------
//  USER → INTERACTION  (MADE)
// ----------------------------------------------------------
MATCH (u:User {user_id: 1}),  (i:Interaction {int_id: 500}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 1}),  (i:Interaction {int_id: 501}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 1}),  (i:Interaction {int_id: 520}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 2}),  (i:Interaction {int_id: 502}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 2}),  (i:Interaction {int_id: 503}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 2}),  (i:Interaction {int_id: 521}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 3}),  (i:Interaction {int_id: 504}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 3}),  (i:Interaction {int_id: 505}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 3}),  (i:Interaction {int_id: 522}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 4}),  (i:Interaction {int_id: 506}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 4}),  (i:Interaction {int_id: 507}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 5}),  (i:Interaction {int_id: 508}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 5}),  (i:Interaction {int_id: 509}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 5}),  (i:Interaction {int_id: 523}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 6}),  (i:Interaction {int_id: 510}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 6}),  (i:Interaction {int_id: 511}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 7}),  (i:Interaction {int_id: 512}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 7}),  (i:Interaction {int_id: 513}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 7}),  (i:Interaction {int_id: 524}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 8}),  (i:Interaction {int_id: 514}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 8}),  (i:Interaction {int_id: 515}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 9}),  (i:Interaction {int_id: 516}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 9}),  (i:Interaction {int_id: 517}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 9}),  (i:Interaction {int_id: 525}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 10}), (i:Interaction {int_id: 518}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 10}), (i:Interaction {int_id: 519}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 11}), (i:Interaction {int_id: 526}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 11}), (i:Interaction {int_id: 527}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 12}), (i:Interaction {int_id: 528}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 12}), (i:Interaction {int_id: 529}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 13}), (i:Interaction {int_id: 530}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 13}), (i:Interaction {int_id: 531}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 14}), (i:Interaction {int_id: 532}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 14}), (i:Interaction {int_id: 533}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 15}), (i:Interaction {int_id: 534}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 15}), (i:Interaction {int_id: 535}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 16}), (i:Interaction {int_id: 536}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 16}), (i:Interaction {int_id: 537}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 17}), (i:Interaction {int_id: 538}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 17}), (i:Interaction {int_id: 539}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 18}), (i:Interaction {int_id: 540}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 18}), (i:Interaction {int_id: 541}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 19}), (i:Interaction {int_id: 542}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 19}), (i:Interaction {int_id: 543}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 20}), (i:Interaction {int_id: 544}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 20}), (i:Interaction {int_id: 545}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 1}),  (i:Interaction {int_id: 546}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 3}),  (i:Interaction {int_id: 547}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 5}),  (i:Interaction {int_id: 548}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 7}),  (i:Interaction {int_id: 549}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 9}),  (i:Interaction {int_id: 550}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 11}), (i:Interaction {int_id: 551}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 13}), (i:Interaction {int_id: 552}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 15}), (i:Interaction {int_id: 553}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 2}),  (i:Interaction {int_id: 554}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 4}),  (i:Interaction {int_id: 555}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 6}),  (i:Interaction {int_id: 556}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 8}),  (i:Interaction {int_id: 557}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 10}), (i:Interaction {int_id: 558}) CREATE (u)-[:MADE]->(i);
MATCH (u:User {user_id: 12}), (i:Interaction {int_id: 559}) CREATE (u)-[:MADE]->(i);

// ----------------------------------------------------------
//  INTERACTION → PLANT  (ABOUT)
// ----------------------------------------------------------
MATCH (i:Interaction {int_id: 500}), (p:Plant {plt_id: 100}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 501}), (p:Plant {plt_id: 104}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 502}), (p:Plant {plt_id: 101}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 503}), (p:Plant {plt_id: 109}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 504}), (p:Plant {plt_id: 102}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 505}), (p:Plant {plt_id: 106}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 506}), (p:Plant {plt_id: 103}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 507}), (p:Plant {plt_id: 103}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 508}), (p:Plant {plt_id: 104}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 509}), (p:Plant {plt_id: 112}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 510}), (p:Plant {plt_id: 113}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 511}), (p:Plant {plt_id: 113}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 512}), (p:Plant {plt_id: 108}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 513}), (p:Plant {plt_id: 111}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 514}), (p:Plant {plt_id: 111}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 515}), (p:Plant {plt_id: 131}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 516}), (p:Plant {plt_id: 116}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 517}), (p:Plant {plt_id: 101}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 518}), (p:Plant {plt_id: 105}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 519}), (p:Plant {plt_id: 121}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 520}), (p:Plant {plt_id: 100}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 521}), (p:Plant {plt_id: 101}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 522}), (p:Plant {plt_id: 102}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 523}), (p:Plant {plt_id: 104}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 524}), (p:Plant {plt_id: 109}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 525}), (p:Plant {plt_id: 108}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 526}), (p:Plant {plt_id: 115}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 527}), (p:Plant {plt_id: 119}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 528}), (p:Plant {plt_id: 125}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 529}), (p:Plant {plt_id: 125}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 530}), (p:Plant {plt_id: 129}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 531}), (p:Plant {plt_id: 134}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 532}), (p:Plant {plt_id: 110}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 533}), (p:Plant {plt_id: 110}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 534}), (p:Plant {plt_id: 123}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 535}), (p:Plant {plt_id: 123}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 536}), (p:Plant {plt_id: 107}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 537}), (p:Plant {plt_id: 128}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 538}), (p:Plant {plt_id: 117}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 539}), (p:Plant {plt_id: 132}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 540}), (p:Plant {plt_id: 126}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 541}), (p:Plant {plt_id: 120}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 542}), (p:Plant {plt_id: 111}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 543}), (p:Plant {plt_id: 131}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 544}), (p:Plant {plt_id: 133}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 545}), (p:Plant {plt_id: 133}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 546}), (p:Plant {plt_id: 118}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 547}), (p:Plant {plt_id: 122}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 548}), (p:Plant {plt_id: 103}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 549}), (p:Plant {plt_id: 114}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 550}), (p:Plant {plt_id: 116}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 551}), (p:Plant {plt_id: 104}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 552}), (p:Plant {plt_id: 108}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 553}), (p:Plant {plt_id: 124}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 554}), (p:Plant {plt_id: 101}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 555}), (p:Plant {plt_id: 103}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 556}), (p:Plant {plt_id: 113}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 557}), (p:Plant {plt_id: 125}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 558}), (p:Plant {plt_id: 105}) CREATE (i)-[:ABOUT]->(p);
MATCH (i:Interaction {int_id: 559}), (p:Plant {plt_id: 119}) CREATE (i)-[:ABOUT]->(p);

// ----------------------------------------------------------
//  INTERACTION → INTERACTION TYPE  (HAS_TYPE)
// ----------------------------------------------------------
MATCH (i:Interaction {int_id: 500}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 501}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 502}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 503}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 504}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 505}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 506}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 507}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 508}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 509}), (t:InteractionType {int_type_id: 407}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 510}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 511}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 512}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 513}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 514}), (t:InteractionType {int_type_id: 407}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 515}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 516}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 517}), (t:InteractionType {int_type_id: 406}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 518}), (t:InteractionType {int_type_id: 409}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 519}), (t:InteractionType {int_type_id: 409}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 520}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 521}), (t:InteractionType {int_type_id: 406}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 522}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 523}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 524}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 525}), (t:InteractionType {int_type_id: 407}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 526}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 527}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 528}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 529}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 530}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 531}), (t:InteractionType {int_type_id: 406}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 532}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 533}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 534}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 535}), (t:InteractionType {int_type_id: 408}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 536}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 537}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 538}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 539}), (t:InteractionType {int_type_id: 408}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 540}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 541}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 542}), (t:InteractionType {int_type_id: 409}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 543}), (t:InteractionType {int_type_id: 407}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 544}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 545}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 546}), (t:InteractionType {int_type_id: 404}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 547}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 548}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 549}), (t:InteractionType {int_type_id: 404}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 550}), (t:InteractionType {int_type_id: 406}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 551}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 552}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 553}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 554}), (t:InteractionType {int_type_id: 405}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 555}), (t:InteractionType {int_type_id: 406}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 556}), (t:InteractionType {int_type_id: 403}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 557}), (t:InteractionType {int_type_id: 401}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 558}), (t:InteractionType {int_type_id: 402}) CREATE (i)-[:HAS_TYPE]->(t);
MATCH (i:Interaction {int_id: 559}), (t:InteractionType {int_type_id: 404}) CREATE (i)-[:HAS_TYPE]->(t);

// ----------------------------------------------------------
//  PLANT → USER PREFERENCE  (MATCHES_PREFERENCE)
// ----------------------------------------------------------
MATCH (p:Plant {plt_id: 100}), (up:UserPreference {user_pref_id: 301}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 100}), (up:UserPreference {user_pref_id: 311}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 101}), (up:UserPreference {user_pref_id: 302}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 101}), (up:UserPreference {user_pref_id: 309}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 102}), (up:UserPreference {user_pref_id: 303}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 102}), (up:UserPreference {user_pref_id: 314}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 103}), (up:UserPreference {user_pref_id: 304}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 103}), (up:UserPreference {user_pref_id: 319}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 104}), (up:UserPreference {user_pref_id: 305}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 104}), (up:UserPreference {user_pref_id: 306}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 105}), (up:UserPreference {user_pref_id: 307}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 106}), (up:UserPreference {user_pref_id: 303}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 107}), (up:UserPreference {user_pref_id: 301}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 108}), (up:UserPreference {user_pref_id: 309}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 108}), (up:UserPreference {user_pref_id: 311}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 109}), (up:UserPreference {user_pref_id: 308}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 109}), (up:UserPreference {user_pref_id: 316}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 110}), (up:UserPreference {user_pref_id: 304}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 111}), (up:UserPreference {user_pref_id: 313}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 112}), (up:UserPreference {user_pref_id: 308}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 113}), (up:UserPreference {user_pref_id: 306}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 113}), (up:UserPreference {user_pref_id: 312}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 114}), (up:UserPreference {user_pref_id: 304}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 115}), (up:UserPreference {user_pref_id: 309}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 116}), (up:UserPreference {user_pref_id: 317}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 117}), (up:UserPreference {user_pref_id: 305}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 118}), (up:UserPreference {user_pref_id: 301}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 119}), (up:UserPreference {user_pref_id: 312}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 120}), (up:UserPreference {user_pref_id: 314}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 121}), (up:UserPreference {user_pref_id: 317}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 122}), (up:UserPreference {user_pref_id: 303}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 123}), (up:UserPreference {user_pref_id: 315}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 124}), (up:UserPreference {user_pref_id: 310}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 125}), (up:UserPreference {user_pref_id: 306}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 126}), (up:UserPreference {user_pref_id: 320}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 127}), (up:UserPreference {user_pref_id: 315}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 128}), (up:UserPreference {user_pref_id: 301}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 129}), (up:UserPreference {user_pref_id: 318}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 130}), (up:UserPreference {user_pref_id: 314}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 131}), (up:UserPreference {user_pref_id: 313}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 132}), (up:UserPreference {user_pref_id: 305}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 133}), (up:UserPreference {user_pref_id: 320}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);
MATCH (p:Plant {plt_id: 134}), (up:UserPreference {user_pref_id: 318}) CREATE (p)-[:MATCHES_PREFERENCE]->(up);

// ----------------------------------------------------------
//  CATEGORY → USER PREFERENCE  (HAS_PREFERENCE)
// ----------------------------------------------------------
MATCH (c:PlantCategory {cat_id: 10}), (up:UserPreference {user_pref_id: 301}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 10}), (up:UserPreference {user_pref_id: 311}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 11}), (up:UserPreference {user_pref_id: 302}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 11}), (up:UserPreference {user_pref_id: 309}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 12}), (up:UserPreference {user_pref_id: 303}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 12}), (up:UserPreference {user_pref_id: 314}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 13}), (up:UserPreference {user_pref_id: 306}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 13}), (up:UserPreference {user_pref_id: 312}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 14}), (up:UserPreference {user_pref_id: 304}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 14}), (up:UserPreference {user_pref_id: 319}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 15}), (up:UserPreference {user_pref_id: 302}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 15}), (up:UserPreference {user_pref_id: 313}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 16}), (up:UserPreference {user_pref_id: 301}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 16}), (up:UserPreference {user_pref_id: 316}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 17}), (up:UserPreference {user_pref_id: 307}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 17}), (up:UserPreference {user_pref_id: 320}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 18}), (up:UserPreference {user_pref_id: 310}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 19}), (up:UserPreference {user_pref_id: 305}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 19}), (up:UserPreference {user_pref_id: 315}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 20}), (up:UserPreference {user_pref_id: 309}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 21}), (up:UserPreference {user_pref_id: 317}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 22}), (up:UserPreference {user_pref_id: 308}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 22}), (up:UserPreference {user_pref_id: 311}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 23}), (up:UserPreference {user_pref_id: 310}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 23}), (up:UserPreference {user_pref_id: 320}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 24}), (up:UserPreference {user_pref_id: 305}) CREATE (c)-[:HAS_PREFERENCE]->(up);
MATCH (c:PlantCategory {cat_id: 24}), (up:UserPreference {user_pref_id: 315}) CREATE (c)-[:HAS_PREFERENCE]->(up);

// ----------------------------------------------------------
//  SIMILAR PLANTS  (SIMILAR_TO — computed similarity score)
// ----------------------------------------------------------
MATCH (a:Plant {plt_id: 100}), (b:Plant {plt_id: 118}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.88}]->(b);
MATCH (a:Plant {plt_id: 100}), (b:Plant {plt_id: 128}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.82}]->(b);
MATCH (a:Plant {plt_id: 104}), (b:Plant {plt_id: 113}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.91}]->(b);
MATCH (a:Plant {plt_id: 104}), (b:Plant {plt_id: 125}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.85}]->(b);
MATCH (a:Plant {plt_id: 101}), (b:Plant {plt_id: 129}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.87}]->(b);
MATCH (a:Plant {plt_id: 101}), (b:Plant {plt_id: 134}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.80}]->(b);
MATCH (a:Plant {plt_id: 102}), (b:Plant {plt_id: 106}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.78}]->(b);
MATCH (a:Plant {plt_id: 102}), (b:Plant {plt_id: 130}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.75}]->(b);
MATCH (a:Plant {plt_id: 103}), (b:Plant {plt_id: 110}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.72}]->(b);
MATCH (a:Plant {plt_id: 107}), (b:Plant {plt_id: 128}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.90}]->(b);
MATCH (a:Plant {plt_id: 108}), (b:Plant {plt_id: 112}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.76}]->(b);
MATCH (a:Plant {plt_id: 117}), (b:Plant {plt_id: 132}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.94}]->(b);
MATCH (a:Plant {plt_id: 109}), (b:Plant {plt_id: 114}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.83}]->(b);
MATCH (a:Plant {plt_id: 116}), (b:Plant {plt_id: 121}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.79}]->(b);
MATCH (a:Plant {plt_id: 105}), (b:Plant {plt_id: 121}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.77}]->(b);
MATCH (a:Plant {plt_id: 115}), (b:Plant {plt_id: 127}) CREATE (a)-[:SIMILAR_TO {similarity_score: 0.71}]->(b);
