extends Node2D

var teto_scene = preload("res://teto.tscn")


func _on_timer_timeout() -> void:
	var teto = teto_scene.instantiate()
	teto.position.x = randf_range(50, 1100)
	teto.position.y = -50
	add_child(teto)
