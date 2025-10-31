class_name Player
extends CharacterBody3D

@export var speed = 5.0
@export var acceleration = 4.0
@export var jump_speed = 8.0
@export var mouse_sensitivity = 0.0015
@export var inventory:Inventory
@export var info:Label
@export var max_hp:int
@export var armor:int
@export var strength:int
var current_hp:int
var current_armor:int
var gold = 0

@onready var health_bar = $"../CanvasLayer/HealthbarOver"
@onready var shield_bar = $"../CanvasLayer/ShieldBar"
@onready var gold_label = $"../CanvasLayer/GoldLabel"
@onready var strength_label = $"../CanvasLayer/StrengthLabel"
@onready var camera = $SpringArm3D/Camera3D

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var jumping = false
var last_floor = true
var interactable = null
var attacks = [
	"1H_Melee_Attack_Slice_Diagonal",
	"1H_Melee_Attack_Slice_Horizontal",
    "1H_Melee_Attack_Chop"
	]
var moveable = true

@onready var spring_arm = $SpringArm3D
@onready var model = $Rig
@onready var anim_tree = $AnimationTree
@onready var anim_state = $AnimationTree.get("parameters/playback")
@export var rotation_speed = 12.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	change_hp(0)
	change_temp_armor(0)
	change_gold(0)
	change_strength(0)

func _physics_process(delta):
	velocity.y += -gravity * delta
	get_move_input(delta)

	if interactable!= null and Input.is_action_just_pressed("interact"):
		$AnimationPlayer.play("Interact")
		interactable.interact(self)

	move_and_slide()
	if velocity.length() > 1.0:
		model.rotation.y = lerp_angle(model.rotation.y, spring_arm.rotation.y, rotation_speed * delta)
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_speed
		jumping = true
		anim_tree.set("parameters/conditions/grounded", false)
	anim_tree.set("parameters/conditions/jumping", jumping)
	if is_on_floor() and not last_floor:
		jumping = false
		anim_tree.set("parameters/conditions/grounded", true)
	if not is_on_floor() and not jumping:
		anim_state.travel("Jump_Idle")
		anim_tree.set("parameters/conditions/grounded", false)
	last_floor = is_on_floor()
	
func get_move_input(delta):
	var vy = velocity.y
	velocity.y = 0
	var input = Input.get_vector("left", "right", "forward", "back")
	var dir = Vector3(input.x, 0, input.y).rotated(Vector3.UP, spring_arm.rotation.y)
	velocity = lerp(velocity, dir * speed, acceleration * delta)
	var vl = velocity * model.transform.basis
	anim_tree.set("parameters/IWR/blend_position", Vector2(vl.x, -vl.z) / speed)
	velocity.y = vy

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		spring_arm.rotation.x -= event.relative.y * mouse_sensitivity
		spring_arm.rotation_degrees.x = clamp(spring_arm.rotation_degrees.x, -90.0, 30.0)
		spring_arm.rotation.y -= event.relative.x * mouse_sensitivity
	#if event.is_action_pressed("attack"):
	#	anim_state.travel(attacks.pick_random())
		
func set_interactable(body):
	interactable = body
func remove_interactable():
	interactable = null

func inv_full():
	return inventory.is_full()

func has_key():
	return inventory.has_key()
	
func use_key():
	inventory.use_key()
	
func change_strength(i:int):
	strength += i
	if strength < 1:
		strength = 1
	strength_label.text = "STR: " + str(strength)

func change_max_hp(i:int):
	max_hp += i
	current_hp += i
	if current_hp < 1:
		current_hp = 1
	if max_hp < 1:
		max_hp = 1
	health_bar.update(current_hp,max_hp)

func change_hp(i:int):
	print(current_hp)
	current_hp += i
	if current_hp > max_hp:
		current_hp = max_hp
	if current_hp > 0:
		health_bar.update(current_hp,max_hp)
	else:
		health_bar.update(0, max_hp)
		game_over()

func change_armor(i:int):
	armor += i
	if armor < 0:
		armor = 0
	reset_armor()
	

func change_temp_armor(i:int):
	current_armor += i
	if armor < 0:
		armor = 0
	shield_bar.update(current_armor)

func change_gold(i:int):
	gold += i
	gold_label.text = str(gold)
	
func attack_anim():
	anim_state.travel(attacks.pick_random())
func cheer_anim():
	anim_state.travel("Cheer")
	
func reset_armor():
	current_armor = armor
	shield_bar.update(current_armor)

func take_damage(amount):
	if amount > current_armor:
		change_hp(current_armor-amount)
	change_temp_armor(-amount)
	
func game_over():
	inventory.empty_inventory()
	anim_state.travel("Death")
	$text_popup.text = "Game Over"
	$text_popup.visible = true
	await get_tree().create_timer(2).timeout
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	get_tree().change_scene_to_file("res://scenes/UI/main_menu.tscn")
