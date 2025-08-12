class_name guest_mesh extends Node3D

@onready var silly_raccoon: MeshInstance3D = $root/Skeleton3D/sillyRaccoon
@onready var silly_cone: MeshInstance3D = $root/Skeleton3D/sillyCone
@onready var silly_woman: MeshInstance3D = $root/Skeleton3D/sillyWoman
@onready var silly_dumb: MeshInstance3D = $root/Skeleton3D/sillyDumb
@onready var silly_spooky: MeshInstance3D = $root/Skeleton3D/sillySpooky

var rand_types: Array[String] = [
	"woman",
	"dumb",
	"spooky"
]
#func _ready() -> void:
	#set_mesh(mesh_types.pick_random())

func set_mesh(val) -> void:
	silly_raccoon.hide()
	silly_cone.hide()
	silly_woman.hide()
	silly_dumb.hide()
	silly_spooky.hide()
	
	
	match val:
		"raccoon":
			silly_raccoon.show()
		"cone":
			silly_cone.show()
		"woman":
			silly_woman.show()
		"dumb":
			silly_dumb.show()
		"spooky":
			silly_spooky.show()
	pass



#func _ready() -> void:
	#
	#var rand = randi_range(0,4)
	#
	#match rand:
		#0:
			#silly_potatoes_006.show()
		#1:
			#silly_potatoes_003.show()
		#2:
			#silly_potatoes_004.show()
		#3:
			#silly_potatoes_002.show()
		#4: 
			#silly_potatoes_005.show()
			#
	#
