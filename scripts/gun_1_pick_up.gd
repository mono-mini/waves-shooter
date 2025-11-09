extends Node3D

@onready var bullet = $"../../../wave 1 water"

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("shot") and visible:
		if bullet:
			var body = bullet.duplicate()
			body.set_meta("running", true)
			$/root/game1.add_child(body)
		else:
			print("error")
