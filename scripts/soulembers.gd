extends Area2D

@onready var game_manager = %GameManager

func _ready():
	if str(get_path()) in game_manager.collected_embers:
		queue_free()

func _on_body_entered(_body):
	game_manager.collected_embers.append(str(get_path()))
	game_manager.add_point()
	queue_free()
