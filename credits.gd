extends CanvasLayer
@onready var texture_button: TextureButton = $Control/Panel/TextureRect/TextureButton
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var button: Button = $Control/Panel/Button

func _ready() -> void:
	texture_button.pressed.connect(pressed)
	button.pressed.connect(pressed)
	
func pressed() -> void:
	animation_player.play_backwards("appear")
	await animation_player.animation_finished
	queue_free()
