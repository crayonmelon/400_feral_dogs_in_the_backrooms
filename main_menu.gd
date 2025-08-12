extends Control
@onready var start: Button = $CanvasLayer/VBoxContainer/Start
const INFINITE_ROOMS = preload("res://infinite_rooms.tscn")
@onready var credits: Button = $CanvasLayer/VBoxContainer/Credits
const CREDITS = preload("res://credits.tscn")

func _ready() -> void:
	start.pressed.connect(start_game) 
	credits.pressed.connect(show_credits) 

func start_game() -> void:
	get_tree().change_scene_to_packed(INFINITE_ROOMS)

func show_credits() -> void: 
	var credits = CREDITS.instantiate()
	add_child(credits)
