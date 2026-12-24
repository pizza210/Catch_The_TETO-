extends Sprite2D

var speed = 530



func _process(delta):
	var direction = Input.get_axis("move_left","move_right")
	position.x += direction * speed * delta
	position.x = clamp(position.x, 80, 1072)


func _on_area_2d_area_entered(area: Area2D) -> void:
	area.get_parent().queue_free()
	get_parent().add_point()
