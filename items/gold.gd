class_name Gold
extends Item

@export var value:int
#Coins twice to make it more likely
var pos_names:Array[String] = ["Coins", "Coins", "Bracelet", "Jewelry", "Emerald", "Ruby"]

func _init() -> void:
	texture = load("res://assets/icons/coins.png")

func on_pickup(body):
	body.change_gold(value)
	player = body
	
func on_hover():
	return str(value) + " gold"

func on_discard():
	player.change_gold(-value)
