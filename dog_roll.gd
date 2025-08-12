extends RigidBody3D

var time = 10

func _ready() -> void:
	await get_tree().create_timer(time).timeout
	queue_free()
