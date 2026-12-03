extends Control

func _ready() -> void:
	Musique.jouer(preload("res://assets/music/musique_menu.mp3"))
	%RetourButton.pressed.connect(_on_retour)
	%RetourButton.grab_focus()
	afficher()

func afficher() -> void:
	var texte := ""
	var noms := ["Facile", "Normal", "Difficile"]
	for diff in 3:
		texte += noms[diff] + "\n"
		var scores := GameManager.lire_scores(diff)
		if scores.is_empty():
			texte += "   Aucun résultat\n"
		for i in scores.size():
			var t := int(scores[i])
			texte += "   %d.  %d:%02d\n" % [i + 1, t / 60, t % 60]
		texte += "\n"
	%Liste.text = texte

func _on_retour() -> void:
	get_tree().change_scene_to_file("res://scenes/menus/main_menu.tscn")
