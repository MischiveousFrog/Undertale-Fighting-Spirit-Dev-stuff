
extends CharacterBody2D

@export var speed : float = 200


func _physics_process(_delta: float) -> void:
	var input_vector := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var slow_input := Input.is_action_pressed("XButton")
	velocity = input_vector * speed
	if input_vector.x != 0 and input_vector.y != 0:
		speed = 270
	else:
		speed = 200
		
	if slow_input:
		speed = 100
	move_and_slide()
