extends Node

const FICHIER := "user://parametres.cfg"

# 0 = Facile, 1 = Normal, 2 = Difficile
var difficulte := 1
var vies := 3

func _ready() -> void:
	charger()

func sauvegarder() -> void:
	var config := ConfigFile.new()
	config.set_value("audio", "musique", AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Musique")))
	config.set_value("audio", "effets", AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Effets")))
	config.set_value("jeu", "difficulte", difficulte)
	config.save(FICHIER)

func charger() -> void:
	var config := ConfigFile.new()
	if config.load(FICHIER) != OK:
		return
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Musique"), config.get_value("audio", "musique", 0.0))
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Effets"), config.get_value("audio", "effets", 0.0))
	difficulte = config.get_value("jeu", "difficulte", 1)

const FICHIER_SCORES := "user://scores.cfg"

func ajouter_score(temps: float) -> void:
	var config := ConfigFile.new()
	config.load(FICHIER_SCORES)
	var liste: Array = config.get_value("scores", str(difficulte), [])
	liste.append(temps)
	liste.sort()
	config.set_value("scores", str(difficulte), liste.slice(0, 5))
	config.save(FICHIER_SCORES)

func lire_scores(diff: int) -> Array:
	var config := ConfigFile.new()
	config.load(FICHIER_SCORES)
	return config.get_value("scores", str(diff), [])
