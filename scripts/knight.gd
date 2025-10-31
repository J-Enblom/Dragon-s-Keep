class_name Knight
extends Player

func _ready() -> void:
	strength = 2
	armor = 1
	current_armor = 1
	max_hp = 2
	current_hp = 2
	super._ready()

func generate_items(l):
	for i in range(5):
		var res = Equipable.new()
		res.name = "Iron armor"
		res.armor = 1
		res.health = 1
		l.append(res)
	for i in range(2):
		var res = Equipable.new()
		res.name = "Steel armor"
		res.armor = 1
		res.health = 2
	for i in range(3):
		var res = Weapon.new()
		res.name = "Iron sword"
		res.strength = 1
		res.texture = load("res://assets/icons/sword.png")
		l.append(res)

	var res = Weapon.new()
	res.name = "Steel sword"
	res.strength = 2
	res.texture = load("res://assets/icons/sword.png")
	l.append(res)
