extends Interactable

@export var strength = 3
var drunk = false
	

func toggle_text(enter:bool):
	if not drunk:
		$SubViewport/Prompt.text = get_prompt()
		$SubViewport/Prompt.visible = enter

func interact(body):
	if not drunk:
		print("gets here")
		drunk = true
		body.change_hp(strength)
		$"../..".queue_free()
