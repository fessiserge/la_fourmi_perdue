extends CanvasLayer

func _ready() -> void:
	visible = false
	%ReprendreButton.pressed.connect(fermer)
	%RecommencerButton.pressed.connect(recommencer)
	%MenuButton.pressed.connect(aller_au_menu)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if visible:
			fermer()
		else:
			ouvrir()
		get_viewport().set_input_as_handled()

func ouvrir() -> void:
	visible = true
	get_tree().paused = true
	%ReprendreButton.grab_focus()

func fermer() -> void:
	visible = false
	get_tree().paused = false

func recommencer() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func aller_au_menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")
