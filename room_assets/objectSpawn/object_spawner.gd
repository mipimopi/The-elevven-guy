extends Node2D

@export var time : float = 2
@export var spawn_position : Array[Node2D]
@export var object_to_spawn : String
@onready var timer: Timer = $Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = time
	timer.start()

func spawn():
	var random_spawn = null
	for object in spawn_position:
		if random_spawn == null:
			var rng = randi_range(1,5)
			if rng == 5:
				random_spawn = object
	if random_spawn == null:
		return
	
	var new_scene = load(object_to_spawn).instantiate()
	get_tree().current_scene.add_child(new_scene)
	new_scene.global_position = random_spawn.global_position
	

func _on_timer_timeout() -> void:
	spawn()
	timer.start()
