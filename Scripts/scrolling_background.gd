extends Node2D

var scroll_speed = 100
var texture_width: float

func _ready():
	texture_width = $Sprite2D.texture.get_width()
	
	# Create second background sprite
	var sprite2 = $Sprite2D.duplicate()
	sprite2.position.x = texture_width
	add_child(sprite2)

func _process(delta):
	position.x -= scroll_speed * delta
	
	if position.x <= -texture_width:
		position.x = 0
