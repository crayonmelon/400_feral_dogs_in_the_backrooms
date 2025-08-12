class_name camera_pivot extends SpringArm3D

@export var positions:Array[Vector3]

func _ready() -> void:
	change_rotation()

func change_rotation() -> void:
	rotation_degrees = positions.pick_random()
	spring_length = randi_range(1,20)
