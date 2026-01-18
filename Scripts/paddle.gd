extends CharacterBody2D

var speed = 525

func _physics_process(delta):
	if Input.is_action_pressed("Left"):
		velocity.x = speed * delta * -1
	elif Input.is_action_pressed("Right"):
		velocity.x = speed * delta
	else:
		velocity.x = 0
	move_and_collide(velocity)
