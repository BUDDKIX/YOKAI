extends CanvasLayer

@onready var game_manager = %GameManager
@onready var score_label = $Control/score/Label
@onready var seals_label = $Control/seals/Label
@onready var game_over_screen = $Control/GameOverScreen
@onready var win_screen = $Control/Winscreen


func _ready() -> void:
	game_over_screen.hide()
	win_screen.hide()

	update_hud(game_manager.seals, game_manager.score)

	game_manager.stats_updated.connect(update_hud)
	game_manager.game_over.connect(show_game_over)


func update_hud(seals_left: int, current_score: int) -> void:
	score_label.text = str(current_score)
	seals_label.text = str(seals_left)


func show_game_over() -> void:
	game_over_screen.show()
	get_tree().paused = true


func show_win_screen() -> void:
	win_screen.show()
	get_tree().paused = true


func _on_button_pressed() -> void:
	get_tree().paused = false
	game_manager.reset_game()
	get_tree().reload_current_scene()


func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	game_manager.reset_game()
	get_tree().change_scene_to_file("res://main_menu.tscn")


func _on_main_menu_button_pressed() -> void:
	_on_main_menu_pressed()
