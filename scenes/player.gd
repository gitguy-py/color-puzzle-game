extends CharacterBody2D

const  max_speed = 550
const  acceleration = 5
const  friction = 8

func _process(delta):
	var input = Vector2(Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
	 Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).normalized()
	
	var lerp_weight = delta * (acceleration if input else friction)
	velocity = lerp(velocity, input * max_speed, lerp_weight)
	
	move_and_slide()

func _on_area_2d_mouse_entered():
	print("green entered")
