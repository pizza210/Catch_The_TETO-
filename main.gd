extends Node2D

var teto_scene = preload("res://teto.tscn")
var score = 0
var lives = 3

func _on_timer_timeout() -> void:
	var teto = teto_scene.instantiate()
	teto.position.x = randf_range(50, 1100)
	teto.position.y = -50
	add_child(teto)
	
	
func add_point():
	score += 10
	$CanvasLayer/ScoreLabel.text = "Score: " + str(score)
	
func lose_life():
	if lives == 0:
		return
	lives -= 1
	$CanvasLayer/LivesLabel.text = "Lives: " + str(lives)
	if lives == 0:
		game_over()
		
func game_over():
	$Timer.stop()
	$Basket.queue_free()
	$CanvasLayer/GameOverLabel.show()
	
	
func _process(_delta):
	if lives == 0 and Input.is_action_just_pressed("ui_accept"):
		get_tree().reload_current_scene()
