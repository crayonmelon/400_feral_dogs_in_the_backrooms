extends Area3D

func _ready() -> void:
	body_entered.connect(kill_player)
	
func kill_player(body: victim) -> void:
	body.kill_player()
	
