extends Area2D

const FILE_BEGIN = "res://scenes/levels/level_"

@export var requires_key: bool = true

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return

	# Check all coins collected
	if body.has_method("has_all_coins"):
		if not body.has_all_coins():
			print("Collect all coins before exiting!")
			return

	# Check key if required
	if requires_key:
		if not body.has_key:
			print("You need a key!")
			return

		# Consume key
		body.has_key = false

	call_deferred("_change_level")


func _change_level() -> void:
	var current_scene_file = get_tree().current_scene.scene_file_path

	var current_level = current_scene_file.get_file() \
		.trim_prefix("level_") \
		.trim_suffix(".tscn") \
		.to_int()

	var next_level_number = current_level + 1
	var next_level_path = FILE_BEGIN + str(next_level_number) + ".tscn"

	if ResourceLoader.exists(next_level_path):
		get_tree().change_scene_to_file(next_level_path)
	else:
		print("Congratulations! You completed the game!")
