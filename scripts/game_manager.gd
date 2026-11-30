extends Node

signal stats_updated(seals, score)
signal game_over

static var seals: int = 3
static var score: int = 0
static var collected_embers: Array = []


func add_point() -> void:
	score += 1
	update_hud()


func lose_seal() -> void:
	seals -= 1
	update_hud()

	if seals <= 0:
		game_over.emit()
	else:
		get_tree().reload_current_scene()


func reset_game() -> void:
	seals = 3
	score = 0
	collected_embers.clear()
	update_hud()


func update_hud() -> void:
	stats_updated.emit(seals, score)
