extends Node2D

@onready var rect_out = %RectOut
@onready var rect_in = %RectIn
@onready var text_container  = %TextContainer
@onready var anim_player  = %AnimationPlayer

var level_names = {
	1 : "jumpy",
	2 : "brigde",
	3 : "money",
	4 : "speedy",
	5 : "snowing",
	6 : "press the buttons",
	7 : "speedy 2",
	8 : "final challenge",
	9 : "the end"
}

func _ready():
	rect_out.visible = false
	rect_in.visible = false
	text_container.visible = false
	
func to_scene(time: float) -> void:
	
	var level_number = RoomSwitcher.current_room
	var level_name = level_names[level_number]
	
	%LblNext.text = level_name
	%LblLevel.text = str(level_number) + "/9"
	await Transition.transition_out(time)
	await text_in_animation()
	

func from_transition(time: float):
	await text_out_animation()
	await Transition.transition_in(time)
func text_in_animation() -> void:
	anim_player.play("text_in")
	anim_player.seek(0, true);
	text_container.visible = true
	await anim_player.animation_finished
	
func text_out_animation() -> void:
	anim_player.play("text_out")
	anim_player.seek(0, true);
	await anim_player.animation_finished
	text_container.visible = false
		
func transition_out(time: float) -> void:
	rect_out.visible = true
	rect_in.visible = false

	var material := rect_out.material as ShaderMaterial
	material.set_shader_parameter("t", 0.0)

	var tween = create_tween()
	tween.tween_method(
		func(value):
			material.set_shader_parameter("t", value),
		0.0,
		1.0,
		time
	)

	await tween.finished	
	
func transition_in(time: float) -> void:
	rect_in.visible = true
	rect_out.visible = false
	
	var material := rect_in.material as ShaderMaterial
	material.set_shader_parameter("t", 0.0)	
	
	var tween = create_tween()
	tween.tween_method(
		func(value):
			material.set_shader_parameter("t", value),
		0.0,
		1.0,
		time
	)

	await tween.finished	

	rect_in.visible = false
