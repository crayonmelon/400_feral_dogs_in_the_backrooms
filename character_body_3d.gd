class_name victim extends CharacterBody3D

const POPUP = preload("res://popup.tscn")

var health = 3
var dead = false
@onready var infinite_rooms: Node3D = $".."

@onready var camera_pivot_inst: camera_pivot = $CameraPivot
@export var healthbar: ProgressBar
@export var camera: Camera3D
@onready var remote_transform_3d: RemoteTransform3D = $CameraPivot/RemoteTransform3D
@onready var potato: Node3D = $potatofuniraccoonpink
@onready var animation_player: AnimationPlayer = $potatofuniraccoonpink/AnimationPlayer
@onready var screams: AudioStreamPlayer3D = $Screams

@onready var audio_stream_player_feet: AudioStreamPlayer3D = $AudioStreamPlayerFeet

var SPEED = .15
const JUMP_VELOCITY = 4.5

var actual_speed = 3
var sprinting: bool = false

func _ready() -> void:
	remote_transform_3d.remote_path = camera.get_path()
	healthbar.value = health

func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("SPRINT"):
		animation_player.speed_scale = 4
		actual_speed = 9
		sprinting = true
		audio_stream_player_feet.volume_db = .0
	else: 
		animation_player.speed_scale = 1
		actual_speed = 3
		sprinting = false
		audio_stream_player_feet.volume_db = -80.0
		
		
	if dead:
		return
	
	animations()

	if not is_on_floor():
		velocity += get_gravity() * delta

	var input_dir = -Vector2(0,1)
	if !sprinting:
		input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		
	var direction := (potato.transform.basis * Vector3(0, 0, -input_dir.y)).normalized()

	
	if direction:
		velocity.x = move_toward(velocity.x, direction.x*actual_speed, SPEED)
		velocity.z = move_toward(velocity.z, direction.z*actual_speed, SPEED)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	potato.rotation_degrees.y += -input_dir.x*2
	move_and_slide()
	
var walking = false
func animations() -> void:
	if velocity.length() > 0 and !walking: 
		animation_player.play("root|walkcycle")
		walking = true
	elif  velocity.length() <= 0: 
		animation_player.play("root|look cycle")
		walking = false


@onready var animation_player_flash: AnimationPlayer = $AnimationPlayer

func kill_player()-> void:
	
	if dead:return
	
	set_collision_layer_value(2, false)
	
	dead = true
	animation_player.play("root|death")
	screams.play()
	
	health -= 1
	healthbar.value = health
	await animation_player.animation_finished
	if health == 0:
		pass
		popupInst()
	else:
		
		animation_player.play("root|walkcycle")
		dead = false
		
		animation_player_flash.play("flash_anim")
		await animation_player_flash.animation_finished
		
		set_collision_layer_value(2, true)


func popupInst() -> void:
	var popupInst:popup = POPUP.instantiate()
	
	get_tree().root.add_child(popupInst)
	popupInst.set_text_value(infinite_rooms.current_room)
	
func increase_health() -> void:
	health += 1
	healthbar.value = health
	
	dead = true
	animation_player.play("root|dancey dance")
	
	await animation_player.animation_finished
	dead = false
	animation_player.play("root|walkcycle")
	
	
