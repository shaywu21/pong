extends Node2D

signal ball_spawned(new_ball)

@onready var deathzone_left: Area2D = $Background/Walls/Death/DeathzoneLeft
@onready var deathzone_right: Area2D = $Background/Walls/Death/DeathzoneRight
@onready var p1_score: Label = $Player1Score
@onready var p2_score: Label = $Player2Score

@export var ball_scene: PackedScene

const ball_spawn_line_x = 640
const spawn_lower_lim_y = 100
const spawn_upper_lim_y = 619

var ball: CharacterBody2D

var _p1_score: int = -1
var _p2_score: int = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_ball()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("reset"):
		kill()
		await holup()
		spawn_ball()

func spawn_ball() -> void:
	var new_ball: Ball = ball_scene.instantiate()
	var xpos: float = ball_spawn_line_x
	var ypos: float = randf_range(spawn_lower_lim_y, spawn_upper_lim_y)

	var angle = randf_range(deg_to_rad(30), deg_to_rad(150))
	if randi() % 2 == 0:
		angle = PI - angle

	var dir = Vector2.from_angle(angle).normalized()

	new_ball.position = Vector2(xpos, ypos)
	new_ball.ball_velocity = dir * 500

	add_child(new_ball)
	ball = new_ball
	ball_spawned.emit(new_ball)

func _on_deathzone_right_body_entered(_ball) -> void:
	_p1_score +=1
	p1_score.text = "%d" % _p1_score
	kill()
	await holup()
	spawn_ball()

func _on_deathzone_left_body_entered(_ball) -> void:
	_p2_score +=1
	p2_score.text = "%d" % _p2_score
	kill()
	await holup()
	spawn_ball()
	
func kill():
	print("killed")
	for child in get_children():
		if child is Ball:
			child.queue_free()
		
func holup():
	print("waited")
	await get_tree().create_timer(0.5).timeout
	print("wait done")
