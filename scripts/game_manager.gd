extends Node

signal stats_updated(seals, score)
signal game_over

static var seals = 3
static var score = 0

func add_point():
	score += 1
	update_hud()

func lose_seal():
	seals -= 1
	update_hud()

	if seals <= 0:
		game_over.emit()
	else:
		get_tree().reload_current_scene()

func reset_game():
	seals = 3
	score = 0
	update_hud()

func update_hud():
	stats_updated.emit(seals, score)
