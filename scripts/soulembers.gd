extends Area2D

@onready var game_manager = %GameManager


func _ready() -> void:
	var ember_path = str(get_path())

	# Don't show embers that have already been collected.
	if ember_path in game_manager.collected_embers:
		queue_free()


func _on_body_entered(_body: Node2D) -> void:
	var ember_path = str(get_path())

	if ember_path in game_manager.collected_embers:
		return

	game_manager.collected_embers.append(ember_path)
	game_manager.add_point()
	queue_free()
