extends Sprite2D

var speed = 550

func _process(delta):
	var direction = Input.get_axis("move_left","move_right")
	position.x += direction * speed * delta
	position.x = clamp(position.x, 80, 1072)
