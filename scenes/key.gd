extends Area2D

@export var key_index :int

func _on_body_entered(body):
	print(body)
	for door in get_parent().get_children():
		if door.name == "Door":
			if door.door_index == key_index:
				door.queue_free()
	
