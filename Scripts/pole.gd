extends Area2D

var speed = 200

@onready var game_manager: Node = get_node("/root/Main/GameManager")

func _process(delta):
	position.x -= speed * delta
	
	if position.x < -600:
		print("bye bye!")
		queue_free()

func _on_body_entered(body):
	game_manager.AddScore() 
