extends Node2D

@onready var timer_2: Timer = $Timer2
@onready var timer: Timer = $Timer
var ball_speed = 350
var score = 0
var hp = 3

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		if Engine.time_scale == 1:
			$Labels/pause_screen.text = "Press ESC to continue"
			Engine.time_scale = 0
		else:
			$Labels/pause_screen.text = ""
			Engine.time_scale = 1
	if score >= 64:
		$Labels/score_board.text = "WINNER WINNER CHICKEN DINNER"
func _on_bottom_body_shape_entered(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	timer.start()
	hp -= 1
	if hp == 2:
		$Hearts/Heart1.queue_free()
	elif hp == 1:
		$Hearts/Heart2.queue_free()
	elif hp == 0:
		$Hearts/Heart3.queue_free()
		timer_2.start()
		
func _on_timer_timeout() -> void:
	$Ball.position = Vector2($Paddle.position.x, 570)
	$Ball.velocity = Vector2(randf_range(-0.5, 0.5), -1).normalized()
	$Ball.speed_inc = 1


func _on_timer_2_timeout() -> void:
	get_tree().reload_current_scene()
