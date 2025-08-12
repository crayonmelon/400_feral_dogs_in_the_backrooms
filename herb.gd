extends Node3D
@onready var area_3d: Area3D = $Area3D

func _ready() -> void:
	area_3d.body_entered.connect(player_entered)

func player_entered(player:victim) -> void:
	player.increase_health()
	queue_free()
