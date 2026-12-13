extends Node

const music = {
	1: "res://music/eat-sa-pizza.wav",
	2: "res://music/happyrobot.mp3",
	3 : "res://music/journey.wav",
	4 : "res://music/boss battle.wav",
	5 : "res://music/yeahhhhh yuh.wav",
	6 : "res://music/start.wav",
	
}

const sound_fx = {
	"coin": "res://music/sounds/coin.wav",
	"click": "res://music/sounds/click.wav",
	"gmae" : "res://music/sounds/gmae.wav",
	"walk" : "res://music/sounds/walk.wav",
	"jump" : "res://music/sounds/blung.mp3",
	"daeth" : "res://music/sounds/death.wav",
}

var player: AudioStreamPlayer
var current_id: int = -1
var last_room: int = -1


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	player = AudioStreamPlayer.new()
	add_child(player)


func _process(_delta: float) -> void:
	if RoomSwitcher.current_room != last_room:
		last_room = RoomSwitcher.current_room
		_on_room_changed(last_room)


func _on_room_changed(room: int) -> void:
	match room:
		0, 9:
			play_music(1)
		1,2:
			stop_music()
			play_music(6)
		3,4:
			stop_music()
			play_music(3)
		5,6:
			stop_music()
			play_music(5)
		7,8:
			stop_music()
			play_music(4)
		_:
			pass


func play_music(id: int, loop: bool = true) -> void:
	if not music.has(id):
		return
	
	if current_id == id and player.playing:
		return
	
	current_id = id
	var stream = load(music[id])
	
	if stream is AudioStreamWAV:
		stream.loop_mode = AudioStreamWAV.LOOP_FORWARD if loop else AudioStreamWAV.LOOP_DISABLED
	elif "loop" in stream:
		stream.loop = loop
	
	player.stream = stream
	player.volume_db = -10
	player.play()


func stop_music() -> void:
	current_id = -1
	player.stop()


func play_sfx(sfx_name: String, pitch_variation: float = 0.0) -> void:
	if not sound_fx.has(sfx_name):
		push_warning("SFX '%s' not found in sound_fx!" % sfx_name)
		return
	
	var sfx_player := AudioStreamPlayer.new()
	sfx_player.stream = load(sound_fx[sfx_name])
	if sfx_name == "daeth":
		sfx_player.volume_db = -10
	
	if pitch_variation > 0.0:
		sfx_player.pitch_scale = randf_range(1.0 - pitch_variation, 1.0 + pitch_variation)
	
	add_child(sfx_player)
	sfx_player.play()
	
	sfx_player.finished.connect(sfx_player.queue_free)
