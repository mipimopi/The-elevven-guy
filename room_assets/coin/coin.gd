extends Area2D

func _on_body_entered(body: Node2D) -> void:
	#add health here detection
	if body.is_in_group("Player") and body.dead == false:
		print("IDK")
		Music.play_sfx("coin",.1)
		CS.add("Coins")
		queue_free()
