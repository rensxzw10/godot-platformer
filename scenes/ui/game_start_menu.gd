extends Control


func _on_start_game_pressed() -> void:
	# do not change this -> link to main menu
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_story_mode_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/levels/level_0.tscn")
