extends Area3D

func _on_area_3d_body_entered(body):
	if body is Interactable:
		
		#if Input.is_action_just_pressed("interact"):
		owner.set_interactable(body)
		body.get_prompt()
		body.toggle_text(true)
	
func _on_area_3d_body_exited(body) -> void:
	owner.remove_interactable();
	body.toggle_text(false)
