extends Control

var mouse_in = false

var draggingDistance
var dir
var dragging
var newPosition = Vector2()

func _ready() -> void:
	mouse_entered.connect(on_mouse_entered)

func on_mouse_entered() -> void:
	mouse_in = true

func _on_mouse_exited():
	if not Rect2(Vector2(), size).has_point(get_local_mouse_position()):
		mouse_in = false


	
func _input(event):
	_on_mouse_exited()
	if event is InputEventMouseButton:
		if mouse_in and Input.is_action_just_pressed("left_click"):
			draggingDistance = global_position.distance_to(get_viewport().get_mouse_position())
			dir = (get_viewport().get_mouse_position() - global_position).normalized()
			dragging = true
			newPosition = get_viewport().get_mouse_position() - draggingDistance * dir
		else:
			dragging = false
			
	elif event is InputEventMouseMotion:
		if dragging:
			newPosition = get_viewport().get_mouse_position() - draggingDistance * dir

func _physics_process(delta):
	if dragging:
		global_position = (newPosition)
		global_position.x = clamp(global_position.x, 0-(size.x/2), get_viewport().size.x -(size.x/2))
		global_position.y = clamp(global_position.y, 0-(size.y/2), get_viewport().size.y -(size.y/2))
	
