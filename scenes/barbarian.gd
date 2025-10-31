class_name Barbarian
extends Player

func _ready() -> void:
	strength = 2
	armor = 0
	current_armor = 0
	max_hp = 4
	current_hp = 4
	super._ready()

func generate_items(l):
	for i in range(3):
		var res = Equipable.new()
		res.name = "Leather armor"
		res.health = 1
		l.append(res)
	var res = Equipable.new()
	res.name = "Bear armor"
	res.health = 3
	l.append(res)
	res = Equipable.new()
	res.name = "Skunk armor"
	res.health = 1
	res.armor = 2
	l.append(res)
	for i in range(2):
		res = Weapon.new()
		res.name = "Iron Axe"
		res.strength = 2
		res.texture = load("res://assets/icons/axe.png")
		l.append(res)
