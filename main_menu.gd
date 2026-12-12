extends CanvasLayer

@onready var play: TextureButton = %Play

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	print("AAAAAAAAAAA")
	Music.play_sfx("click")
	RoomSwitcher.switch_room(1)
	
	await get_tree().create_timer(0.5).timeout
	CS.complete_reset()
	visible = false
