extends VBoxContainer

var heart_full = preload("res://assets/icons/hud_heartFull.png")
var heart_empty = preload("res://assets/icons/hud_heartEmpty.png")

func update(value, max):

	for y in get_child_count():
		var bar = get_child(y)
		for i in bar.get_child_count():
			var x = (y * bar.get_child_count()) + i
			if value > x:
				bar.get_child(i).texture = heart_full
				bar.get_child(i).visible = true
			elif max > x:
				bar.get_child(i).texture = heart_empty
				bar.get_child(i).visible = true
			else:
				bar.get_child(i).visible = false
