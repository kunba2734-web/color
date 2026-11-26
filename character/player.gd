extends CharacterBody2D

@export var speed := 50
var dir_x : float
@export var jump_strength := 250
var gravity := 10

func get_input():
	dir_x = Input.get_axis("left", "right")
	$Body.flip_h = dir_x > 0
	if Input.is_action_just_pressed("jump"):
		velocity.y = -jump_strength

func apply_gravity():
	velocity.y += gravity


func _physics_process(_delta: float) -> void:
	get_input()
	velocity.x = dir_x * speed
	apply_gravity()
	move_and_slide()
