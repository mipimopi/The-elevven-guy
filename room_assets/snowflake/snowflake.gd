extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.y += 200*delta
	rotation_degrees += 20*delta
	
	if global_position.y < -670:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	#add health here detection
	if body.is_in_group("Player") and body.dead == false:
		print("IDK")
		CS.add("Snow")
		queue_free()
