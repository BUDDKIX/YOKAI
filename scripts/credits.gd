extends Control


func _on_back_pressed() -> void:
	# Return to the main menu when the back button is pressed.
	get_tree().change_scene_to_file("res://main_menu.tscn")
