extends Sprite2D

var speed = 250
var teto = [
	preload("res://teto4.png"),
	preload("res://teto3.png"),
	preload("res://teto2.png"),
	preload("res://teto1.png")
]

func _ready():
	texture = teto.pick_random()
	
	
func _process(delta):
	position.y += speed * delta
	if position.y > 700:
		get_parent().lose_life()
		queue_free()
