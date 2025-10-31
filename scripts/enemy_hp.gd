extends HBoxContainer

func update(value):
	for i in get_child_count():
		get_child(-i).visible = value > i
