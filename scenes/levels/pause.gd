extends Node2D

@onready var pause_panel = $PausePanel

func _ready():
	pass
	
func _process(delta):
	if Input.is_action_just_pressed("pause"):
		get_tree().paused = true
		pause_panel.show()

func _on_resume_pressed() -> void:
	pause_panel.hide()
	get_tree().paused = false

func _on_restart_pressed() -> void:
	print("restart")
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_menu_pressed() -> void:
	print("restart")
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/ui/game_start_menu.tscn")
	

func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
