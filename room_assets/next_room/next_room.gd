extends Area2D

@export var exit_LEVELS : bool = false
@export var next_room : int = 1

func _on_body_entered(body: Node2D) -> void:
	#add health here detection
	if body.is_in_group("Player"):
		if exit_LEVELS:
			RoomSwitcher.delete_objects_in_room()
			RoomSwitcher.exit_levels()
		elif not body.dead:
			LevelOverview.complete()
			#RoomSwitcher.delete_objects_in_room()
			#RoomSwitcher.switch_room(next_room)
