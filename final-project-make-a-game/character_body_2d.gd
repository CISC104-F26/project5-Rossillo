extends CharacterBody2D

var score = 0
var is_dead = false

const JUMP_VELOCITY = -425.0

func _physics_process(delta: float) -> void:
	if not is_dead:
		score += delta

	# Apply gravity.
	if not is_on_floor():
		velocity.y += get_gravity().y * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	is_dead = true
	$"../Game Over Menu".show()
	$"../Player Character".hide()
	$"../Object Spawner/Timer".stop()



func _on_evil_triangle_body_entered(body: Node2D) -> void:
	is_dead = true
	$"../Game Over Menu".show()
	$"../Player Character".hide()
	$"../Object Spawner/Timer".stop()
