extends CharacterBody2D

@onready var main: Node2D = $".."
var max_x_vec = 0.6
var dir
var speed_inc = 1

func _ready() -> void:
	velocity = Vector2(randf_range(-0.5, 0.5), -1).normalized()
	$"../Labels/score_board".text = str(main.score)

func _process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta * main.ball_speed * speed_inc)
	var collider
	if collision:
		collider = collision.get_collider()
		if collider == $"../Paddle":
			velocity = new_direction(collider)
		elif collider == $"../borders":
			velocity = velocity.bounce(collision.get_normal())
		else:
			velocity = velocity.bounce(collision.get_normal())
			main.score += 1
			collider.queue_free()
			$"../Labels/score_board".text = str(main.score)
			speed_inc += 0.08
	clamp(speed_inc, 1, 1.52)
func new_direction(collider):
	var ball_x = position.x
	var paddle_x = collider.position.x
	var dist = ball_x - paddle_x
	var new_dir :Vector2
	
	if velocity.y > 0:
		new_dir.y = -1
	else:
		new_dir.y = 1
	new_dir.x = (dist / 12 / 2) * max_x_vec
	return new_dir.normalized()
