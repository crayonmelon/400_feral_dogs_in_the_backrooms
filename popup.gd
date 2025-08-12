class_name popup extends CanvasLayer
@onready var button: Button = $Control/Panel/Button

@onready var label: Label = $Control/Panel/Label

var text: Array[String] = [
	"they call me the seven tricksters","one time is nothing, many times is something", "the sunshine helps the grounded flower", 
"a romancer never fails", "when you open a door, a dog follows", 'a wise master once asked his student "whats your name" the student replied with Geremy', 
'the pigs said unto another before being slaughtered: I am scared of knives and sharp objects', 
'fail once and you failed once. fail ten times and you failed ten times. fail a hundrer and, heh, you failed a hundrer times', 
'always bet on red', 'a winner is better than a loser', 'a blackjack player once asked a poker player "whats the difference" and the poker player said The house always wins',
'life without at least one friend is worth nothing', 'opening a window is the same as taking a step', 'what an animal doesnt expect the master already knows'
]

func _ready() -> void:
	button.pressed.connect(reset_game)

func set_text_value(val:int) -> void:
	
	var display_text = "You made it to room: " + str(val) + "\n \n"
	
	display_text = display_text + '"' + text.pick_random() + '"'
	label.set_text(display_text)

func reset_game() -> void:
	get_tree().reload_current_scene()
	queue_free()
