class_name floor extends Node3D

@export var curve :Curve

var dialogue: Dictionary[int, String] = {
	0: "Hey there boyo, girlo, or theyo, welcome to the backrooms!!!",
	3: "oh no!!! fucK!!!!! a feral dog!!!! We gotta get you outta here!",
	10: "Your doing a great job!!! did you know you can use SHIFT to sprint!!! its useful, and can even defeat dogs, but it uses some of your health!!! YIKES!!!!!",
	20: "Wow, 20 whole rooms??? thats so many... and youre working up quite a sweat running away from those dogs... oh my.",
	30: "IM A BUILDING A MACHINE. ITLL GET YOU OUT OF THERE. CAN I SAY, YOU LOOK DASHING!!!",
	40: "My machine!!! It's coming along quite well.. almost as well as you look!!",
	50: "the way you run from those dastardly dogs... if i had a heart it would be fluttering!!",
	60: "those feral dogs, I'd estimate there's nearly 400 of them!! Which, coincidentally, is how much I'd spend on you if we were to go on a date!!!",
	70: "My machine is nearly finished!!! just need to take a quick trip to the store to get an EMP Light Muzzle!!!!",
	80: "Goodness me, you have such fine legs.",
	90: "Nearly there!! just 10 more rooms and i can get you out, with my machine!!! And give you a little smooch as well!",
	99: "My love!!!!! Enter the machine!!!!!! Come be free of these feral terrors!!!!"
	}

enum floor_dir_type {Left, Forward, Right, Back}
var floor_dir : floor_dir_type

const FERAL_DOG = preload("res://models/feral_dog/feralDog.tscn")

var room_number : int
signal player_is_here(int)

const POPUP_SKELLY = preload("res://popup_skelly.tscn")

@onready var player_detector_area_3d: Area3D = $PlayerDetectorArea3D

@onready var right_wall: MeshInstance3D = $WALLS/wall_right
@onready var left_wall: MeshInstance3D = $WALLS/wall_left
@onready var forward_wall: MeshInstance3D = $WALLS/wall_forward
@onready var back_wall: MeshInstance3D = $WALLS/wall_back

@onready var light_fixture: MeshInstance3D = $LightFixture
@onready var herb: Node3D = $herb
@onready var penis_inpector: Node3D = $penis_inpector
@onready var player_detector_area_for_love: Area3D = $PlayerDetectorAreaForLove



func _ready() -> void:
	player_detector_area_3d.body_entered.connect(update_player_location)
	spawn_dog()
	random_spawn()
	spawn_popup_spawner()
	player_detector_area_for_love.body_entered.connect(spawn_popup)

func update_player_location(body:Node3D) -> void:
	player_is_here.emit(room_number)

func walls(type: floor_dir_type) -> void:
	
	match type:
		floor_dir_type.Forward:
			forward_wall.show()
			forward_wall.get_child(0).set_collision_layer_value(1, true)

		floor_dir_type.Left:
			left_wall.show()
			left_wall.get_child(0).set_collision_layer_value(1, true)

		floor_dir_type.Right:
			right_wall.show()
			right_wall.get_child(0).set_collision_layer_value(1, true)

		floor_dir_type.Back:
			back_wall.show()
			back_wall.get_child(0).set_collision_layer_value(1, true)

func random_spawn() -> void: 
	light_fixture.hide()
	herb.hide()
	penis_inpector.hide()
	herb.process_mode = Node.PROCESS_MODE_DISABLED
	
	#if randi_range(0,3) == 0:
		#light_fixture.show()

	if randi_range(0,5) == 0:
		herb.show()
		herb.process_mode = Node.PROCESS_MODE_INHERIT

func spawn_dog() -> void:
	
	if room_number < 5:
		return
	
	var spawn_num = clampi(curve.sample(room_number), 1,400)
	
	print("spawn number: ", spawn_num)
	
	for e in spawn_num:
		var dog_inst = FERAL_DOG.instantiate()
		dog_inst.position = dog_inst.global_position + Vector3(0,5,0)
		
		await get_tree().create_timer(.1).timeout
		add_child(dog_inst)

func spawn_walls() -> void:
	back_wall.show()
	right_wall.show()
	left_wall.show()

func spawn_popup_spawner() -> void:
	print(room_number)
	
	if room_number == 0: 
		spawn_popup(null) 
		
	if room_number == 3:
		return
	
	if room_number == 99:return
	
	if room_number == 100:
		penis_inpector.show()
	
	if room_number == 0:
		player_detector_area_for_love.queue_free()
		return
	
	if !room_number % 10 == 0:
		player_detector_area_for_love.queue_free()
		return
	
func spawn_popup(body) -> void:
	player_detector_area_for_love.queue_free()
	
	if !dialogue.keys().has(room_number):
		return
	
	var popup_inst = POPUP_SKELLY.instantiate()
	add_child(popup_inst)
	popup_inst.set_text_value(dialogue[room_number])
