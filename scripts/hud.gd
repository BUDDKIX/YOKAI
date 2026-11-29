extends CanvasLayer

@onready var game_manager = %GameManager
@onready var score_label = $Control/score/Label
@onready var seals_label = $Control/seals/Label
@onready var game_over_screen = find_child("GameOverScreen", true, false)
@onready var win_screen = find_child("Winscreen", true, false)

func _ready():
	game_over_screen.hide()
	win_screen.hide()
	update_hud(game_manager.seals, game_manager.score)

	game_manager.stats_updated.connect(update_hud)
	game_manager.game_over.connect(show_game_over)
	game_manager.game_won.connect(show_win_screen)

func update_hud(seals_left, score):
	score_label.text = str(score)
	seals_label.text = str(seals_left)

func show_game_over():
	game_over_screen.show()
	get_tree().paused = true

func show_win_screen():
	win_screen.show()
	get_tree().paused = true

func _on_button_pressed():
	get_tree().paused = false
	game_manager.reset_game()
	get_tree().reload_current_scene()

func _on_main_menu_pressed():
	get_tree().paused = false
	game_manager.reset_game()
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_main_menu_button_pressed():
	_on_main_menu_pressed()
