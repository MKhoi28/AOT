extends Node

enum Zone { INSIDE_SINA, BETWEEN_SINA_ROSE, BETWEEN_ROSE_MARIA, SHIGANSHINA, FOREST, FIELDS }

const ZONE_CONFIGS = {
	Zone.INSIDE_SINA: {
		"level_range": Vector2i(0, 0),
		"hp_multiplier": 0.0,
		"speed_multiplier": 0.0,
		"strength_multiplier": 0.0,
		"can_spawn_abnormal": false,
	},
	Zone.BETWEEN_SINA_ROSE: {
		"level_range": Vector2i(0, 0),
		"hp_multiplier": 0.0,
		"speed_multiplier": 0.0,
		"strength_multiplier": 0.0,
		"can_spawn_abnormal": false,
	},
	Zone.BETWEEN_ROSE_MARIA: {
		"level_range": Vector2i(0, 0),
		"hp_multiplier": 0.0,
		"speed_multiplier": 0.0,
		"strength_multiplier": 0.0,
		"can_spawn_abnormal": false,
	},
	Zone.SHIGANSHINA: {
		"level_range": Vector2i(1, 3),
		"hp_multiplier": 1.0,
		"speed_multiplier": 1.0,
		"strength_multiplier": 1.0,
		"can_spawn_abnormal": false,
	},
	Zone.FIELDS: {
		"level_range": Vector2i(4, 7),
		"hp_multiplier": 2.0,
		"speed_multiplier": 1.4,
		"strength_multiplier": 1.5,
		"can_spawn_abnormal": false,
	},
	Zone.FOREST: {
		"level_range": Vector2i(8, 12),
		"hp_multiplier": 4.0,
		"speed_multiplier": 1.8,
		"strength_multiplier": 2.5,
		"can_spawn_abnormal": true,
	},
}

var current_zone: Zone = Zone.INSIDE_SINA
signal zone_changed(new_zone: Zone)

func get_titan_config() -> Dictionary:
	return ZONE_CONFIGS[current_zone]

func set_zone(zone: Zone) -> void:
	if zone == current_zone:
		return
	current_zone = zone
	zone_changed.emit(current_zone)
	print("Entered zone: ", Zone.keys()[zone])
