extends Node2D


func _on_run_pressed() -> void:
	$CenterContainer/MainButtons.visible = false
	$CenterContainer/CharacterSelect.visible = true
	


func _on_highscore_pressed() -> void:
	var s = Globals.load_highscore()
	$CenterContainer/HighscoreMenu/Score.text = "Highscore: " + str(s)
	$CenterContainer/MainButtons.visible = false
	$CenterContainer/HighscoreMenu.visible = true

func _on_credits_pressed() -> void:
	$CenterContainer/MainButtons.visible = false
	$CenterContainer/CreditsMenu.visible = true

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	$CenterContainer/MainButtons.visible = true
	$CenterContainer/HighscoreMenu.visible = false
	$CenterContainer/CreditsMenu.visible = false
	$CenterContainer/CharacterSelect.visible = false

func _start_game():
	Globals.corridor_scene = preload("res://rooms/corridor.tscn")
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_class_pressed() -> void:
	Globals.character = "Knight"
	_start_game()


func _on_class_2_pressed() -> void:
	Globals.character = "Barbarian"
	_start_game()
