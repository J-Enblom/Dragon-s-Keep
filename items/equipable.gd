class_name Equipable
extends Item

@export var armor:int = 0
@export var health:int = 0

func _init() -> void:
	texture = load("res://assets/icons/armor.png")

func on_pickup(body):
	player = body
	player.change_armor(armor)
	player.change_max_hp(health)

func on_hover():
	var res = ""
	if armor != 0:
		res = res + "Armor: +" + str(armor) + "\n"
	if health != 0:
		res = res + "Max Hp +" + str(health)
	return res

func on_discard():
	player.change_armor(-armor)
	player.change_max_hp(-health)
