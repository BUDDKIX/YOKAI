extends Node

signal stats_updated(seals, score)
signal game_over
signal game_won

static var seals = 3
static var score = 0
static var collected_embers = []

func add_point():
	score += 1
	update_hud()
	if score >= 50:
		game_won.emit()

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
	collected_embers.clear()
	update_hud()

func update_hud():
	stats_updated.emit(seals, score)
