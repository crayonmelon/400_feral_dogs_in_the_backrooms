extends RemoteTransform3D
@onready var character_body_3d: CharacterBody3D = $"../.."
@onready var head_3d: Node3D = $"../../head3d"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	look_at(head_3d.global_position)
