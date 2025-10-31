extends Area3D

@onready var attack_button = $"../CanvasLayer/Fight_UI/attack_button"
@onready var defend_button = $"../CanvasLayer/Fight_UI/defend_button"
@onready var counter_button = $"../CanvasLayer/Fight_UI/counter_button"
@onready var info = $"../CanvasLayer/Fight_UI/attacks"
@onready var enemy = $".."

var pos = ["attack", "counter", "defend"]
var player:Player

func _ready():
	attack_button.pressed.connect(_attack.bind("attack"))
	defend_button.pressed.connect(_attack.bind("defend"))
	counter_button.pressed.connect(_attack.bind("counter"))

func _on_body_entered(body: Node3D) -> void:
	player = body
	$"../Camera3D".current = true
	$"../CanvasLayer".visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func victory():
	$"../Camera3D".current = false
	$"../CanvasLayer".visible = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	player.cheer_anim()
	player.reset_armor()
	enemy.queue_free()

func _attack(move):
	attack_button.disabled = true
	defend_button.disabled = true
	counter_button.disabled = true
	var enemy_move = pos.pick_random()
	info.text = "Player used " + str(move) + "\nEnemy used " + str(enemy_move)
	player.attack_anim()
	enemy.attack_anim()
	await get_tree().create_timer(2).timeout
	_damage_calc(move, enemy_move)
	attack_button.disabled = false
	defend_button.disabled = false
	counter_button.disabled = false
	info.text = ""
	
func _damage_calc(move, enemy_move):
	if move == enemy_move:
		player.take_damage(enemy.strength)
		enemy.take_damage(player.strength)
	elif move == "attack":
		if enemy_move == "defend":
			enemy.take_damage(player.strength)
		else:
			player.take_damage(enemy.strength)
	elif move == "defend":
		if enemy_move == "counter":
			enemy.take_damage(player.strength)
		else:
			player.take_damage(enemy.strength)
	else:
		if enemy_move == "attack":
			enemy.take_damage(player.strength)
		else:
			player.take_damage(enemy.strength)
			
	if enemy.hp < 1 and player.current_hp > 0:
		victory()
	
	
