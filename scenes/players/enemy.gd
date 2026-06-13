extends RigidBody2D

@onready var anim = $AnimatedSprite2D
@onready var enemy_sfx: AudioStreamPlayer2D = $enemy_sfx

var is_dead = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if is_dead:
		return

	if body.name == "CharacterBody2D":
		var y_delta = position.y - body.position.y

		if y_delta > 10:
			print("Destroy enemy")

			is_dead = true
			enemy_sfx.play()

			# disable collision safely
			$CollisionShape2D.set_deferred("disabled", true)

			# play death animation
			anim.play("death")

			# throw enemy away
			linear_velocity = Vector2(200, -150)
			angular_velocity = 5.0

			# remove after a short delay
			await get_tree().create_timer(1.0).timeout
			queue_free()

			# bounce player
			body.jump()

		else:
			print("Decrease Player")
			body.respawn()


func _on_animated_sprite_2d_animation_finished() -> void:
	if anim.animation == "death" and is_dead:
		anim.stop()
