class_name Enemy
extends Node3D

@export var hp:int
@export var strength:int
@onready var hp_bar = $CanvasLayer/Fight_UI/EnemyHP
@onready var anim_player = $AnimationPlayer

var attacks = [
	"Melee_1H_Attack_Chop",
	"Melee_1H_Attack_Slice_Diagonal",
	"Melee_1H_Attack_Slice_Horizontal",
	"Melee_1H_Attack_Jump_Chop"
]

func _ready():
	hp_bar.update(hp)
	
func attack_anim():
	anim_player.play(attacks.pick_random())

func take_damage(value):
	hp -= value
	hp_bar.update(hp)
