extends Node2D

var teto_scene = preload("res://teto.tscn")
var score = 0
var lives = 3
var high_score = 0

const SAVE_PATH = "user://save.json"

func _on_timer_timeout() -> void:
	var teto = teto_scene.instantiate()
	teto.position.x = randf_range(50, 1100)
	teto.position.y = -50
	add_child(teto)
	
	
func _ready():
	load_high_score()
	
func add_point():
	score += 10
	$CanvasLayer/ScoreLabel.text = "Score: " + str(score)
	$CatchSound.play()
	if score % 90 == 0:
		$Timer.wait_time = max(0.5, $Timer.wait_time - 0.1)
		$Basket.speed = min(900, $Basket.speed + 50)
	
	
func lose_life():
	if lives == 0:
		return
	lives -= 1
	$MissSound.play()
	$CanvasLayer/LivesLabel.text = "Lives: " + str(lives)
	if lives == 0:
		game_over()
		
func game_over():
	$Timer.stop()
	$Basket.queue_free()
	$CanvasLayer/GameOverLabel.show()
	$GameOverSound.play()
	$Music.stop()
	$CanvasLayer/RestartButton.show()
	if score > high_score:
		high_score = score
		save_high_score()
		$CanvasLayer/HighScoreLabel.text = "Best: " + str(high_score)
	
func _process(_delta):
	if lives == 0 and Input.is_action_just_pressed("ui_accept"):
		get_tree().reload_current_scene()


func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func save_high_score():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify({"high_score" : high_score}))

func load_high_score():
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	high_score = int(data["high_score"])
	$CanvasLayer/HighScoreLabel.text = "Best: " + str(high_score)
