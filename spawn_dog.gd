extends Node3D

var active = true

const DOG_ROLL = preload("res://dog_roll.tscn")
@onready var timer: Timer = $Timer

func _ready() -> void:
	timer.timeout.connect(spawn_dog)
	
func spawn_dog() -> void:

	if !active:
		print("off")
		return

	var dog_inst: RigidBody3D = DOG_ROLL.instantiate()

	dog_inst.position = position
	dog_inst.rotation = rotation
	get_tree().root.add_child(dog_inst)

func set_active(val:bool):
	active = val
