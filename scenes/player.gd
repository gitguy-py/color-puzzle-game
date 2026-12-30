extends CharacterBody2D

const  max_speed = 550
const  acceleration = 5
const  friction = 8

@export var color_changes :int

func _process(delta):
	var input = Vector2(Input.get_action_strength("move_right") - Input.get_action_strength("move_left"),
	 Input.get_action_strength("move_down") - Input.get_action_strength("move_up")).normalized()
	
	var lerp_weight = delta * (acceleration if input else friction)
	velocity = lerp(velocity, input * max_speed, lerp_weight)
	
	move_and_slide()
	
	if Input.is_action_just_pressed("show_color_wheel"):
		if $"../CanvasLayer/ColorWheel".visible == true:
			$"../CanvasLayer/ColorWheel".visible = false
		else:
			$"../CanvasLayer/ColorWheel".visible = true

func _on_yellow_button_pressed():
	if color_changes > 0:
		color_changes -= 1
		$"../CanvasLayer/ColorWheel".visible = false
		%ChangesLabel.text = "Changes Left : " + str(color_changes)
		$PlayerSprite.texture.region = Rect2(251,258,196,136)
		for color in $"../walls".get_children():
			if color.name == "yellow":
				color.process_mode = Node.PROCESS_MODE_DISABLED
			else:
				color.process_mode = Node.PROCESS_MODE_INHERIT


func _on_red_button_pressed():
	if color_changes > 0:
		color_changes -= 1
		$"../CanvasLayer/ColorWheel".visible = false
		%ChangesLabel.text = "Changes Left : " + str(color_changes)
		$PlayerSprite.texture.region = Rect2(55,060,170,123)
		for color in $"../walls".get_children():
			if color.name == "red":
				color.process_mode = Node.PROCESS_MODE_DISABLED
			else:
				color.process_mode = Node.PROCESS_MODE_INHERIT

func _on_blue_button_pressed():
	if color_changes > 0:
		color_changes -= 1
		$"../CanvasLayer/ColorWheel".visible = false
		%ChangesLabel.text = "Changes Left : " + str(color_changes)
		$PlayerSprite.texture.region = Rect2(40,242,181,115)
		for color in $"../walls".get_children():
			if color.name == "blue":
				color.process_mode = Node.PROCESS_MODE_DISABLED
			else:
				color.process_mode = Node.PROCESS_MODE_INHERIT

func _on_green_button_pressed():
	if color_changes > 0:
		color_changes -= 1
		$"../CanvasLayer/ColorWheel".visible = false
		%ChangesLabel.text = "Changes Left : " + str(color_changes)
		$PlayerSprite.texture.region = Rect2(284,69,148,119)
		for color in $"../walls".get_children():
			if color.name == "green":
				color.process_mode = Node.PROCESS_MODE_DISABLED
			else:
				color.process_mode = Node.PROCESS_MODE_INHERIT
