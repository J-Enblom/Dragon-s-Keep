class_name exit_door
extends Interactable

func toggle_text(enter:bool):
	
	$SubViewport/Prompt.text = get_prompt()
	$SubViewport/Prompt.visible = enter

func interact(body):
	var i = Globals.load_highscore()
	if body.gold > i:
		Globals.save_highscore(body.gold)
	body.inventory.empty_inventory()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tree().change_scene_to_file("res://scenes/UI/main_menu.tscn")
	
