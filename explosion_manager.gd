extends Node

const EXPLOSION = preload("res://explosion.tscn")

func explode_at(place : Vector3):
	var explosion_inst = EXPLOSION.instantiate()
	get_viewport().add_child(explosion_inst)
	explosion_inst.global_position = place
	
