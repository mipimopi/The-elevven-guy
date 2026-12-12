@tool
extends NinePatchRect

@export var padding: Vector2 = Vector2(4, 4):
	set(value):
		padding = value
		_update_collision()

@onready var static_body: StaticBody2D = $StaticBody2D
@onready var collision_shape: CollisionShape2D = $StaticBody2D/CollisionShape2D


func _ready() -> void:
	if collision_shape and collision_shape.shape:
		collision_shape.shape = collision_shape.shape.duplicate()
	
	_update_collision()
	if not resized.is_connected(_update_collision):
		resized.connect(_update_collision)


func _update_collision() -> void:
	if not static_body or not collision_shape or not collision_shape.shape is RectangleShape2D:
		return
	
	static_body.position = Vector2.ZERO
	static_body.scale = Vector2.ONE
	
	# Subtract padding from both sides (padding * 2) and keep it centered
	collision_shape.shape.size = (size - padding * 2.0).max(Vector2.ONE)
	collision_shape.position = size / 2.0
