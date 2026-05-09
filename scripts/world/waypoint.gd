extends Node3D

@export var waypoint_name: String = "Unknown"
@export var is_unlocked: bool = false

signal waypoint_unlocked(wp_name: String)

@onready var label = $Label3D
@onready var area = $Area3D

func _ready():
	label.text = waypoint_name
	area.body_entered.connect(_on_body_entered)
	_update_visuals()

func _on_body_entered(body):
	if body.is_in_group("player") and not is_unlocked:
		is_unlocked = true
		waypoint_unlocked.emit(waypoint_name)
		print("Waypoint unlocked: ", waypoint_name)
		_update_visuals()

func _update_visuals():
	if is_unlocked:
		$MeshInstance3D.get_active_material(0).albedo_color = Color.YELLOW
	else:
		$MeshInstance3D.get_active_material(0).albedo_color = Color.GRAY
