extends CharacterBody2D


const SPEED = 100.0


func _physics_process(_delta: float) -> void:
	var input_vector = Vector2.ZERO
	
	#Checks to see if the "up" input is being press every frame and goes up the Y-AXIS
	if Input.is_action_pressed("ui_up"):
		input_vector.y -= 1
	#Checks to see if the "down" input is being press every frame and goes up the Y-AXIS
	if Input.is_action_pressed("ui_down"):
		input_vector.y += 1
	#Checks to see if the "left" input is being press every frame and goes up the Y-AXIS
	if Input.is_action_pressed("ui_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("ui_right"):
		input_vector.x += 1
		
	velocity = input_vector * SPEED
		
	move_and_slide()
