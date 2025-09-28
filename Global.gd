extends Node

# Define archetypes as an enum
enum Archetype { BERSERKER, TANK, SCOUT, LANCER }

# Player choices
var selected_character: String = ""
var selected_archetype: int = -1  # -1 = not selected yet

# Archetype data
var archetype_data = {
	Archetype.BERSERKER: { "damage_bonus": 5, "speed_bonus": 0, "health_bonus": 0, "special": "scale_damage_with_missing_health" },
	Archetype.TANK:      { "damage_bonus": 0, "speed_bonus": -50, "health_bonus": 50 },
	Archetype.SCOUT:     { "damage_bonus": -5, "speed_bonus": 100, "health_bonus": 0 },
	Archetype.LANCER:{ "damage_bonus": 0, "speed_bonus": -20, "health_bonus": 0, "attack_range_bonus": 50 }
}
