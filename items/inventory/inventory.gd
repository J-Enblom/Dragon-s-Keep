class_name Inventory
extends Resource

signal update

@export var items: Array[Item]

func add_item(item:Item):
	for i in range(items.size()):
		if items[i] == null:
			items[i] = item
			break
	update.emit()

func size():
	return items.size()

func remove_item(item:Item):
	for i in range(items.size()):
		if items[i] == item:
			items[i] = null;
			break
	update.emit()

func is_full():
	return !items.has(null)
	
func has_key():
	for i in range(items.size()):
		if items[i] is Key:
			return true
	return false
	
func use_key():
	for i in range(items.size()):
		if items[i] is Key:
			remove_item(items[i])
			break
			
func empty_inventory():
	for i in range(items.size()):
		items[i] = null
