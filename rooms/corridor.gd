@tool
extends DungeonRoom3D

func _ready():
	super._ready()
	dungeon_done_generating.connect(remove_unused_doors)

func remove_unused_doors():
	if get_door_by_node($"door_models/DOOR?_A").get_room_leads_to() != null:
		$wall_models/WALL_A.queue_free()
	else:
		$wall_models/WALL_A.visible = true
		$"door_models/DOOR?_A".queue_free()
	if get_door_by_node($"door_models/DOOR?_B").get_room_leads_to() != null:
		$wall_models/WALL_B.queue_free()
	else:
		$wall_models/WALL_B.visible = true
		$"door_models/DOOR?_B".queue_free()
	if get_door_by_node($"door_models/DOOR?_C").get_room_leads_to() != null:
		$wall_models/WALL_C.queue_free()
	else:
		$wall_models/WALL_C.visible = true
		$"door_models/DOOR?_C".queue_free()
	if get_door_by_node($"door_models/DOOR?_D").get_room_leads_to() != null:
		$wall_models/WALL_D.queue_free()
	else:
		$wall_models/WALL_D.visible = true
		$"door_models/DOOR?_D".queue_free()
	pass
	#for door in $"..".get_doors():
	#	if door.get_room_leads_to() == null:
	#		door.door_node.queue_free()
	#if $"..".get_door_by_node($"door_models/DOOR?_A").get_room_leads_to() == null:
	#	$"wall_models/WALL_A".queue_free()
