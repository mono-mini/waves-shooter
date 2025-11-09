extends Node3D

@onready var cam = $"../player/Camera3D"
@onready var player = $"../player"

var speed = 50.0  # Скорость пули
var bullet_damage = 10  # Урон пули
var forward_direction: Vector3

func _ready() -> void:
	forward_direction = -cam.global_transform.basis.z
	rotation.y = cam.rotation.y
	if get_meta("running", true):
		position = player.position + forward_direction * 1

func _physics_process(delta: float) -> void:
	# Проверяем метаданные перед движением пули
	if get_meta("running", false):
		# Движение пули вперед от камеры
		global_translate(forward_direction * speed * delta)
	if position.x < -1000 or position.x > 1000 or position.y < -1000 or position.y > 1000 or position.z < -1000 or position.z > 1000:
		queue_free()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body == CharacterBody3D and body.name != "player":
		var _hp = body.get_meta("hp")
		_hp -= bullet_damage
		body.set_meta("hp", _hp)
