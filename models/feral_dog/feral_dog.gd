extends RigidBody3D

@onready var area_3d_detect: Area3D = $Area3DDetect
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

var target:Node3D = null

const move_speed = 1.5
const JUMP_VELOCITY = 4.5

func _ready() -> void:
	area_3d_detect.body_entered.connect(player_entered)
	
	await get_tree().create_timer(randf_range(0,.2)).timeout
	audio_stream_player_3d.play()

func _physics_process(delta: float) -> void:

	if target == null:
		return
		
	navigation_agent_3d.set_target_position(target.global_position)
	var direction = global_position.direction_to(target.global_position)
	
	apply_central_force(direction*move_speed)

func player_entered(body) -> void:
	target = body
