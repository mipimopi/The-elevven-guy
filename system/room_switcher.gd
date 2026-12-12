extends Node

var current_room = 0
var current_room_node
var in_level : bool = false

var player
const PLAYER_SCENE = "res://player.tscn"
const ROOMS_FOLDER : Dictionary = {
	1: "res://rooms/room_1.tscn",
	2: "res://rooms/room_2.tscn",
	3: "res://rooms/room_3.tscn",
	4: "res://rooms/room_4.tscn",
	5: "res://rooms/room_5.tscn",
	6: "res://rooms/room_6.tscn",
	7: "res://rooms/room_7.tscn",
	8: "res://rooms/room_8.tscn",
	9: "res://rooms/room_9.tscn",
	10: "res://rooms/room_10.tscn",
	11: "res://rooms/room_11.tscn",
}

func delete_objects_in_room():
	await get_tree().create_timer(0.5).timeout
	for object : Node in get_tree().current_scene.get_children():
		if object.is_in_group("LevelObjects"):
			object.queue_free()

func switch_room(to_room: int) -> void:
	in_level = true
	var room_to_switch = ROOMS_FOLDER.get(to_room)
	if not room_to_switch: return
	
	var loaded_room = load(room_to_switch).instantiate()
	if not loaded_room: return
	
	#transition
	current_room = to_room
	Transition.to_scene(.5)
	await get_tree().create_timer(0.5).timeout
	
	if current_room_node:
		current_room_node.queue_free()
	get_tree().current_scene.add_child(loaded_room)
	current_room_node = loaded_room
	current_room_node.add_to_group("Rooms")
	
	
	if player:
		player.queue_free()
		player = null
	
	var player_spawn
	for object in current_room_node.get_children():
		if object.is_in_group("PlayerSpawn"):
			player_spawn = object
	
	if not player_spawn:
		printerr("NO PLAYER SPAWN IN "+room_to_switch)
		return
	#spawn player
	var new_player : Node2D = load(PLAYER_SCENE).instantiate()
	get_tree().current_scene.add_child(new_player)
	player = new_player
	player.global_position = player_spawn.global_position
	Transition.from_transition(0.5)
	

func exit_levels():
	in_level = false
	if player:
		player.queue_free()
		player = null
	if current_room_node:
		current_room_node.queue_free()
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#await get_tree().create_timer(0.2).timeout
	#switch_room(1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
