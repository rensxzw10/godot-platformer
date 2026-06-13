extends CharacterBody2D

var speed = 130
var jump_force = -250
var gravity = 900

var coin_counter = 0
var total_coins = 0
var has_key = false

@onready var anim = $AnimatedSprite2D
@onready var coin_label = %coin_count
@onready var jump_sfx: AudioStreamPlayer2D = $jump_sfx
@onready var coin_sfx: AudioStreamPlayer2D = $coin_sfx
@onready var key_sfx: AudioStreamPlayer2D = $key_sfx
@onready var death_sfx: AudioStreamPlayer2D = $death_sfx

var is_attacking = false
var is_dead = false
var was_on_floor = true
var is_pushing = false

func _ready():
	total_coins = get_tree().get_nodes_in_group("coin").size()
	coin_label.text = str(coin_counter) + "/" + str(total_coins)

func respawn():
	call_deferred("_reload_scene")

func _reload_scene():
	get_tree().reload_current_scene()

func jump():
	velocity.y = jump_force

func bounce():
	velocity.y = -300

func has_all_coins() -> bool:
	return coin_counter >= total_coins

func _physics_process(delta):

	if is_dead:
		return

	is_pushing = false

	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor() and not is_attacking:
		velocity.y = jump_force
		jump_sfx.play()

	# Movement
	var direction = 0

	if not is_attacking:

		if Input.is_action_pressed("left"):
			direction -= 1
			anim.flip_h = true

		if Input.is_action_pressed("right"):
			direction += 1
			anim.flip_h = false

	velocity.x = direction * speed

	# Attack
	if Input.is_action_just_pressed("attack") and not is_attacking:
		attack()

	move_and_slide()

	# Pushable block collisions
	for i in range(get_slide_collision_count()):

		var collision = get_slide_collision(i)
		var collider = collision.get_collider()

		if collider == null:
			continue

		if collider is movable_block:

			if abs(collision.get_normal().x) > 0.7 and direction != 0:
				is_pushing = true

			var push_dir = -collision.get_normal()
			collider.apply_central_impulse(push_dir * 20)

	update_animation()

	# Landing animation
	if is_on_floor() and not was_on_floor:
		anim.play("landing")

	was_on_floor = is_on_floor()

func update_animation():

	if is_dead:
		return

	if is_attacking:
		return

	if is_pushing and is_on_floor():
		anim.play("push")
		return

	if not is_on_floor():

		if velocity.y < 0:
			anim.play("jump")
		else:
			anim.play("fall")

		return

	if velocity.x != 0:
		anim.play("walk")
	else:
		anim.play("idle")

func attack():

	if is_attacking:
		return

	is_attacking = true
	velocity.x = 0

	anim.play("attack")

	await anim.animation_finished

	is_attacking = false

func die():

	if is_dead:
		return

	is_dead = true
	velocity = Vector2.ZERO

	death_sfx.play()
	anim.play("dying")

	await anim.animation_finished

	respawn()

func _on_area_2d_area_entered(area: Area2D) -> void:

	# Coin
	if area.is_in_group("coin"):
		set_count(coin_counter + 1)
		coin_sfx.play()

	# Key
	if area.is_in_group("key"):
		has_key = true
		print("Key picked up!")
		key_sfx.play()

		if area.has_method("pickup"):
			area.pickup()
		else:
			area.queue_free()

func set_count(new_coin_count: int) -> void:
	coin_counter = new_coin_count
	coin_label.text = str(coin_counter) + "/" + str(total_coins)
