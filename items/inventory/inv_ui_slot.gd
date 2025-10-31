extends Button

@onready var item_visual: Sprite2D = $CenterContainer/Panel/item_display
@onready var tool_tip = preload("res://scenes/UI/tool_tip.tscn")

var local_item:Item

func update(item:Item):
	if !item:
		item_visual.visible = false
		local_item = null
	else:
		item_visual.visible = true
		item_visual.texture = item.texture
		local_item = item

func _on_mouse_entered() -> void:
	if local_item != null:
		var tool_tip_instace = tool_tip.instantiate()
		tool_tip_instace.item_title = local_item.name
		tool_tip_instace.info = local_item.on_hover()
		tool_tip_instace.position = get_parent().get_global_transform_with_canvas().origin - Vector2(300,0)
		
		add_child(tool_tip_instace)
		if has_node("ToolTip"):
			get_node("ToolTip").show()
		


func _on_mouse_exited() -> void:
	if has_node("ToolTip"):
		get_node("ToolTip").free()
