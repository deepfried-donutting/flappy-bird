extends CharacterBody2D

const JUMP_VELOCITY = -400.0
var is_dead = false

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if not is_dead:
		if not is_on_floor():
			# Animation handling
			anim.play("Fly")
		else:
			anim.play("Walk")

		# Handle jump.
		if Input.is_action_just_pressed("ui_accept"):
			velocity.y = JUMP_VELOCITY

	if not is_on_floor():
		# Add the gravity.
		velocity += get_gravity() * delta
	
	move_and_slide()


func die():
	print("Bird died!")
	is_dead = true
	anim.play("Death")
	var game_manager = get_node("/root/Main/GameManager")
	game_manager.start_death_sequence()
