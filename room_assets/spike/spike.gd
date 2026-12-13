extends Area2D

@export var kill : bool = true
#@export var next_room : int = 1


func _on_body_entered(body: Node2D) -> void:
	#add health here detection
	if body.is_in_group("Player") and body.dead == false:
		print("IDK")
		if kill:
			CS.reset()
			body.death()
			body.dead = true
			await  get_tree().create_timer(0.1).timeout # wait for some time
			RoomSwitcher.switch_room(RoomSwitcher.current_room)
