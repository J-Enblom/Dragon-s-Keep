extends Node3D

@export var items:Array[Item] = []
#The array gold_values determines how many gold items there are and what values they have
@export var gold_values:Array[int] = [5,30,40,40,50,50,50,70,70,80,80,100,100,120,125,150,300,350,400,400,500,500,700,1050,1500]

@onready var player:Player

func _ready():
	$Dungeon.corridor_room_scene = Globals.corridor_scene
	if Globals.character == "Knight":
		player = $Knight
		$Barbarian.queue_free()
	else:
		player = $Barbarian
		$Knight.queue_free()
	player._ready()
	await get_tree().process_frame
	$Dungeon.generate()
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	generate_loot()
	player.camera.current = true
	

func _input(_event):
	if Input.is_action_just_pressed("escape"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

# TODO: generate armor, generate class specific items
func generate_loot():
	randomize()
	generate_gold()
	generate_keys()
	player.generate_items(items)

func generate_gold():
	for i in range (gold_values.size()):
		var res = Gold.new()
		res.name = res.pos_names.pick_random()
		res.value = gold_values[i]
		items.append(res)

func generate_keys():
	for i in range (5):
		var res = Key.new()
		res.name = "Key"
		items.append(res)
