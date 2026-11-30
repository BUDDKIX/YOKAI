extends Area2D

@export var required_embers: int = 50

@onready var game_manager = get_tree().get_first_node_in_group("game_manager")
@onready var hud = get_tree().get_first_node_in_group("hud")


func _process(_delta: float) -> void:
	if game_manager == null:
		return

	# Keep the portal faded until the player has enough embers.
	if game_manager.score >= required_embers:
		modulate.a = 1.0
	else:
		modulate.a = 0.4


func _on_body_entered(body: Node2D) -> void:
	if not body is CharacterBody2D or game_manager == null:
		return

	var remaining = required_embers - game_manager.score

	if remaining > 0:
		print("The portal is still locked. You need ", remaining, " more embers.")
		return

	if hud != null:
		hud.show_win_screen()
