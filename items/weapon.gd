class_name Weapon
extends Item

@export var strength:int = 0

func on_pickup(body):
	player = body
	player.change_strength(strength)

func on_hover():
	return "Strength: +" + str(strength)

func on_discard():
	player.change_strength(-strength)
