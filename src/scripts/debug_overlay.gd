extends CanvasLayer

var memoire_min := INF
var memoire_max := 0.0

func _ready() -> void:
	visible = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("debug"):
		visible = not visible

func _process(delta: float) -> void:
	var memoire := Performance.get_monitor(Performance.MEMORY_STATIC) / 1048576.0
	memoire_min = minf(memoire_min, memoire)
	memoire_max = maxf(memoire_max, memoire)
	if not visible:
		return
	%Infos.text = "FPS : %d\nMémoire : %.1f Mo\nMémoire min : %.1f Mo\nMémoire max : %.1f Mo\nNœuds : %d" % [
		Engine.get_frames_per_second(), memoire, memoire_min, memoire_max,
		Performance.get_monitor(Performance.OBJECT_NODE_COUNT)]
