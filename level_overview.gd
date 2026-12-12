extends CanvasLayer

var completed = false
var stats_completed = false

@onready var continiue: Label = %Continiue
@onready var completion: Label = %Completion
@onready var incompletion: Label = %Incompletion
@onready var screen: Control = %Screen
@onready var stats: VBoxContainer = %Stats

@onready var restart: Label = %Restart
@onready var restart_image: TextureRect = %RestartImage
@onready var next_level_image: TextureRect = %NextLevelImage
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var stats_container: VBoxContainer = %StatsContainer
@onready var restart_2: Label = %Restart2

@onready var temp: HBoxContainer = %Temp

func clear_stats():
	for object in stats_container.get_children():
		if object.name != "Temp":
			object.queue_free()

func setup_stats(room : int):
	clear_stats()
	
	var current_stats = CS.get_room_stats(room)
	if not current_stats:
		return
	
	stats_completed = true
	for stat_name in current_stats:
		var stat_value = current_stats[stat_name]
		
		var new_stat_label = temp.duplicate()
		new_stat_label.get_node("Name").text = stat_name
		new_stat_label.get_node("Count").text = str(int(stat_value)) + "/11"
		new_stat_label.visible = true
		new_stat_label.name = "STAT"
		stats_container.add_child(new_stat_label)
		
		if not int(stat_value) == 11:
			stats_completed = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	visible = false

func complete():
	setup_stats(RoomSwitcher.current_room)
	animation_player.play("intro")
	visible = true
	completed = true
	if stats_completed:
		Music.play_sfx("gmae")
		completion.visible = true
	else:
		incompletion.visible = true
	#get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if stats_completed:
		next_level_image.visible = true
		restart_image.visible = false
		restart.text = "Next"
	else:
		next_level_image.visible = false
		restart_image.visible = true
		restart.text = "Restart"

func reset_board():
	visible = true
	completed = false
	completion.visible = false
	incompletion.visible = false
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	next_level_image.visible = false
	restart_image.visible = true
	restart.text = "Restart"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if RoomSwitcher.in_level == true and not completed:
		if Input.is_action_just_pressed("esc"):
			setup_stats(RoomSwitcher.current_room)
			animation_player.play("intro")
			visible = not visible
			get_tree().paused = true if visible else false
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if visible else Input.MOUSE_MODE_HIDDEN


func _on_restart_button_pressed() -> void:
	Music.play_sfx("click")
	if completed and stats_completed:
		
		get_tree().paused = false
		RoomSwitcher.switch_room(RoomSwitcher.current_room + 1)
		await get_tree().create_timer(0.5).timeout
		CS.complete_reset()
		reset_board()
		RoomSwitcher.delete_objects_in_room()
		visible = false
		
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	else:
		print("RESTART")
		CS.complete_reset()
		get_tree().paused = false
		RoomSwitcher.switch_room(RoomSwitcher.current_room)
		await get_tree().create_timer(0.5).timeout
		reset_board()
		RoomSwitcher.delete_objects_in_room()
		visible = false
		
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
