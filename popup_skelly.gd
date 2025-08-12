extends CanvasLayer

@onready var timer: Timer = $Timer
@onready var label: Label = $Control/Panel/Label

@onready var button_top: Button = $Control/Panel/Button
@onready var button: Button = $Control/Panel/Button
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var timer_finished = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(time_out)
	button.pressed.connect(close_popup)
	button_top.pressed.connect(close_popup)
	
func set_text_value(val:String) -> void:
	label.set_text(val)

func _process(delta: float) -> void:
	if timer_finished:
		button.text = "okey?!"
		return
		
	button.text = str(int(timer.time_left))

func time_out() -> void:
	button.disabled = false
	button_top.disabled = false
	
func close_popup() -> void:
	
	animation_player.play_backwards("appear")
	await animation_player.animation_finished
	timer_finished = true
	button.text = "okey?!"
	queue_free()
