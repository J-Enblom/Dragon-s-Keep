extends Interactable

var opened = false
@export var locked = false

func _on_interacted(body: Variant) -> void:
	opened = true
	$SubViewport/Prompt.visible = false
	$AnimationPlayer.play("open")
	$AudioStreamPlayer3D.play()
	body.use_key()

func toggle_text(enter:bool):
	if not opened:
		$SubViewport/Prompt.text = get_prompt()
		$SubViewport/Prompt.visible = enter

func interact(body):
	if not opened and not locked:
		interacted.emit(body)
	elif not opened and locked and body.has_key():
		interacted.emit(body)
	elif locked and !body.has_key():
		body.info.text = "Need key to unlock"
		body.info.visible = true
		await get_tree().create_timer(1).timeout
		body.info.visible = false
