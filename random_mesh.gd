extends Skeleton3D

@onready var silly_raccoon: MeshInstance3D = $sillyRaccoon
@onready var silly_cone: MeshInstance3D = $sillyCone
@onready var silly_woman: MeshInstance3D = $sillyWoman
@onready var silly_dumb: MeshInstance3D = $sillyDumb
@onready var silly_spooky: MeshInstance3D = $sillySpooky

func _ready() -> void:
	silly_raccoon.hide()
	silly_cone.hide()
	silly_woman.hide()
	silly_dumb.hide()
	silly_spooky.hide()
	
	var rand_val = randi_range(0,4)
	
	match rand_val:
		0:silly_raccoon.show()
		1:silly_dumb.show()
		2:silly_cone.show()
		3:silly_woman.show()
		4:silly_spooky.show()
