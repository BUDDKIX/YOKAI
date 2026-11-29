extends Area2D

@export var required_embers = 50

@onready var game_manager = get_tree().get_first_node_in_group("game_manager")
@onready var hud = get_tree().get_first_node_in_group("hud")

func _process(_delta):
	# Dim the portal until all 50 embers are collected
	if game_manager and game_manager.score >= required_embers:
		modulate.a = 1.0
	else:
		modulate.a = 0.4

func _on_body_entered(body):
	if not body is CharacterBody2D:
		return

	if game_manager and game_manager.score >= required_embers:
		if hud:
			hud.show_win_screen()
	else:
		print("Portal locked! Collect 50 soul embers.")
