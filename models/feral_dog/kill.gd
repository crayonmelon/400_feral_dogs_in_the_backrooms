extends Area3D
@onready var feral_dog: RigidBody3D = $".."

func _ready() -> void:
	body_entered.connect(kill_player)
	
func kill_player(body: victim) -> void:
	if body is victim:
		print("hello", body.sprinting)
		if body.sprinting:
			ExplosionManager.explode_at(global_position)
			feral_dog.queue_free()
		else:
			body.kill_player()
	
