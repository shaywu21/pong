extends CharacterBody2D

@export var SPEED = 600.0

var target_y: float = 0
var ball: CharacterBody2D = null

func _ready():
	if Settings.is_multiplayer == false:
		set_process(false)
		await wait_for_ball()
		await get_tree().create_timer(0.2).timeout
		set_process(true)
	else:
		ball = null

func wait_for_ball():
	while not is_instance_valid(ball):
		ball = get_tree().get_first_node_in_group("Ball")
		await get_tree().create_timer(0.1).timeout

func _process(_delta: float) -> void:
	if not is_instance_valid(ball):
		ball = null
		set_process(false)
		return
	#this part was in the if statement : ball.position.x > 640 and
	if ball.ball_velocity > Vector2(0, 0):
		target_y = ball.position.y

	var direction = sign(target_y - position.y)
	velocity.y = direction * SPEED
	move_and_slide()

func _on_game_ball_spawned(new_ball):
	ball = new_ball
	set_process(true)
