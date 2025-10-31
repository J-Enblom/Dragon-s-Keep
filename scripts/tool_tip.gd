class_name ToolTip
extends Popup

var item_title:String
var info:String

func _ready():
	$NinePatchRect/MarginContainer/VBoxContainer/ItemName.text = item_title
	$NinePatchRect/MarginContainer/VBoxContainer/ItemInfo.text = info
