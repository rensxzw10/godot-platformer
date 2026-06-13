extends Area2D

var speed = 70
var direction = -1

func _process(delta):
	position.x += speed * direction * delta


func _on_body_entered(body):
	if body.name == "Player":
		if body.velocity.y > 0 and body.global_position.y < global_position.y:
			body.bounce()
			queue_free()
		else:
			body.die()
