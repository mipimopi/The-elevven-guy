extends Area2D

var pressed = false
@export var node_to_trigger : AnimationPlayer
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player") and not body.dead:
		if not pressed:
			pressed = true
			Music.play_sfx("click")
			CS.add("Buttons")
			animated_sprite_2d.play("pressed")
			#node_to_trigger.play("trigger")
