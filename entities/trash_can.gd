extends Node3D

@export var keyScene: PackedScene
@export_range(1, 100, 1) var max_fill: int = 3

@onready var key_spawn: Marker3D = $keySpawn
@onready var full: Node3D = $Full
@onready var trash_interact: Area3D = $TrashInteract

var has_spawned_key: bool = false
var current_fill: int = 0


func _ready() -> void:
	full.visible = false

func _on_trash_interact_body_entered(body: Node3D) -> void:
	if not body is ToiletPaper:
		return
	# Don't accept anything once the trash can is full.
	if current_fill >= max_fill:
		return
	# Track the item being thrown in.
	current_fill += 1
	# Add time to the player's shit meter.
	var player: Node = get_tree().get_first_node_in_group("player")
	if player:
		var shit_meter: Node = player.get_node_or_null("shitMeter")
		if shit_meter and shit_meter.has_method("add_time"):
			shit_meter.add_time(body.timerAdd)
	# Spawn the key once.
	if keyScene and not has_spawned_key:
		var key: Node = keyScene.instantiate()
		get_tree().current_scene.add_child(key)
		if key is Node3D:
			key.global_position = key_spawn.global_position
		has_spawned_key = true
	# Remove the toilet paper.
	body.queue_free()
	# Check whether the trash can is full.
	if current_fill >= max_fill:
		current_fill = max_fill
		full.visible = true
		trash_interact.monitoring = false
