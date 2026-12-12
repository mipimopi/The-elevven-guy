extends TextureRect

@export var movement_direction : Vector2
@export var movement_speed : float

var start_pos : Vector2

func _ready() -> void:
	start_pos = position
	move()

func move() -> void:
	var tween = create_tween().set_loops()
	
	tween.tween_callback(func(): position = start_pos)
	tween.tween_property(self, "position", position+Vector2(128,128)*movement_direction, movement_speed)
