extends AudioStreamPlayer

func _ready() -> void:
	bus = "Musique"
	process_mode = Node.PROCESS_MODE_ALWAYS

func jouer(morceau: AudioStream) -> void:
	if stream == morceau and playing:
		return
	stream = morceau
	play()
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("mute"):
		var muet := AudioServer.is_bus_mute(0)
		AudioServer.set_bus_mute(0, not muet)
func effet(son: AudioStream) -> void:
	var lecteur := AudioStreamPlayer.new()
	lecteur.stream = son
	lecteur.bus = "Effets"
	add_child(lecteur)
	lecteur.play()
	lecteur.finished.connect(lecteur.queue_free)
