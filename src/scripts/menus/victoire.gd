extends Control

func _ready() -> void:
	Musique.effet(preload("res://assets/music/victoire.wav"))
	%RejouerButton.pressed.connect(_on_rejouer)
	%MenuButton.pressed.connect(_on_menu)
	%QuitterButton.pressed.connect(_on_quitter)
	%RejouerButton.grab_focus()

func _on_rejouer() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_menu() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")

func _on_quitter() -> void:
	get_tree().quit()
