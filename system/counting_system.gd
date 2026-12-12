extends Node


var raw_time: float = 0.0

var count: Dictionary = {
	"Jumps": {
		"value": 0,
		"resettable": true,
		"levels": [1, 2,8,6,7]
	},
	"Time": {
		"value": 0.0,
		"resettable": true,
		"levels": [4,7]
	},
	"Deaths": {
		"value": 0,
		"resettable": false,
		"levels": [2,8]
	},
	"Coins": {
		"value": 0,
		"resettable": true,
		"levels": [3,8,7]
	},
	"Snow": {
		"value": 0,
		"resettable": true,
		"levels": [5,8]
	},
	"Buttons": {
		"value": 0,
		"resettable": true,
		"levels": [6]
	},
}


func add(stat_name: String, amount: float = 1.0) -> void:
	if not count.has(stat_name):
		return
	count[stat_name]["value"] += amount


func get_room_stats(room: int = RoomSwitcher.current_room) -> Dictionary:
	var visible_stats: Dictionary = {}
	
	for stat_name in count:
		if room in count[stat_name]["levels"]:
			visible_stats[stat_name] = count[stat_name]["value"]
			
	return visible_stats


func reset() -> void:
	for stat_name in count:
		var stat: Dictionary = count[stat_name]
		if stat["resettable"] == true:
			stat["value"] = 0.0 if stat["value"] is float else 0
	if count["Time"]["resettable"]:
		raw_time = 0.0


func complete_reset() -> void:
	for stat_name in count:
		var stat: Dictionary = count[stat_name]
		stat["value"] = 0.0 if stat["value"] is float else 0
	raw_time = 0.0


func _process(delta: float) -> void:
	raw_time += delta
	if raw_time < 11.0:
		count["Time"]["value"] = raw_time
	elif raw_time < 12.0:
		count["Time"]["value"] = 11.0
	else:
		count["Time"]["value"] = raw_time - 1.0
