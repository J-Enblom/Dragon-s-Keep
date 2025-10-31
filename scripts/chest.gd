extends Interactable

var opened = false

func _on_interacted(body: Variant) -> void:
	$AudioStreamPlayer3D.play() # Replace with function body.

func toggle_text(enter:bool):
	if not opened:
		$SubViewport/Prompt.text = get_prompt()
		$SubViewport/Prompt.visible = enter
		

func interact(body):
	if not opened and !body.inv_full():
		give_item(body)
		opened = true
		$SubViewport/Prompt.visible = false
		$"../../AnimationPlayer".play("open")
		interacted.emit(body)
	elif body.inv_full():
		body.info.text = "Inventory full"
		body.info.visible = true
		await get_tree().create_timer(1).timeout
		body.info.visible = false

func give_item(body):
	randomize()
	var n:int = randi_range(0,(body.owner.items.size() - 1))
	var item:Item = body.owner.items[n]
	body.owner.items.remove_at(n)
	body.inventory.add_item(item)
	item.on_pickup(body)
	
