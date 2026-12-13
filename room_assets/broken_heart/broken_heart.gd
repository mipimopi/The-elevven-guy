extends StaticBody2D

@export var current_heart : int = 0



func _ready():
	var current_best = -1
	var best_object = null
	for object in get_tree().get_nodes_in_group("LevelObjects"):
		if "current_heart" in object:
			if object.current_heart > current_best:
				current_best = object.current_heart
				best_object = object

	if best_object != null:
		current_heart = best_object.current_heart + 1
		print("Added 1 heart to ", best_object.name, " -> now: ", best_object.current_heart)
