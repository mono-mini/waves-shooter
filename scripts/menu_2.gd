extends Control


func _on_play_pressed() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	hide()


func _on_quit_pressed() -> void:
	get_tree().quit()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if visible == false:
			visible = true
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			visible = false
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
