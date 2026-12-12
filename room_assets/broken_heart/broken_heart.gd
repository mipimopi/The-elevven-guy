extends StaticBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func  _enter_tree() -> void:
	await  get_tree().create_timer(1).timeout
	animated_sprite_2d.visible = true
