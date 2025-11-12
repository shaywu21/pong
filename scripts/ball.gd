extends CharacterBody2D
class_name Ball
@onready var bounce_sfx: AudioStreamPlayer = $BounceSFX

@export var ball_velocity: Vector2


func _physics_process(delta: float) -> void:
	#if not is_instance_valid(self):
		#return
	var collision_info = move_and_collide(ball_velocity * delta)
	if collision_info:
		ball_velocity = ball_velocity.bounce(collision_info.get_normal())
		bounce_sfx.play()


func _process(_delta: float) -> void:
	pass
