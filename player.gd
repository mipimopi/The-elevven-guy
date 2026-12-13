extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -500.0
var dead = false

var is_walking = false
@onready var animated_sprite_2d: AnimatedSprite2D = $Sprite
@onready var walk: Timer = $walk

func death():
	var broken_heart = load("res://room_assets/broken_heart/broken_heart.tscn").instantiate()
	broken_heart.global_position = global_position
	broken_heart.global_position.y -= 20
	Music.play_sfx("daeth",.05)
	get_tree().current_scene.add_child(broken_heart)
	CS.add("Deaths")

func _physics_process(delta: float) -> void:
	if not LevelOverview.completed:
		
		if not dead:
			if Input.is_action_just_pressed("respawn"):
				dead = true
				Music.play_sfx("daeth",.05)
				RoomSwitcher.switch_room(RoomSwitcher.current_room)
				CS.reset()
			elif Input.is_action_just_pressed("rewind"):
				print("CCCCCC")
				Music.play_sfx("daeth",.05)
				var current_best = 0
				var best_object = null

				for object in get_tree().get_nodes_in_group("LevelObjects"):
					print("BBBBBBB")
					if "current_heart" in object:
						print("DDDDDD")
						if object.current_heart > current_best:
							current_best = object.current_heart
							best_object = object
				if best_object != null:
					print("Best object is: ", best_object.name, " with ", current_best)
					RoomSwitcher.switch_room(RoomSwitcher.current_room)
					CS.add("Deaths",-1)
					best_object.queue_free()
					CS.reset()
				dead = true
		
		if Input.is_action_pressed("jump") and is_on_floor():
			animated_sprite_2d.play("jump")
			Music.play_sfx("jump",0.05)
			CS.add("Jumps")
			velocity.y = JUMP_VELOCITY

		var direction := Input.get_axis("left", "right")
		if direction and not dead:
			animated_sprite_2d.play("walking")
			if is_on_floor():
				is_walking = true
			else:
				is_walking = false
			animated_sprite_2d.flip_h = true if direction < 0 else false
			velocity.x = direction * SPEED
		else:
			is_walking = false
			if not dead:
				animated_sprite_2d.play("idle")
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
		
		if not is_on_floor():
			animated_sprite_2d.play("jump")
			velocity += get_gravity() * delta
		if dead:
			animated_sprite_2d.play("death")
			
		if not dead:
			move_and_slide()


func _on_walk_timeout() -> void:
	if is_walking:
		walk.start()
		Music.play_sfx("walk",.1)
