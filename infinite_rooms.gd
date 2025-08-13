extends Node3D
@onready var character_body_3d: victim = $CharacterBody3D
@onready var room_counter: RichTextLabel = $CanvasLayer/Panel2/HBoxContainer/roomCounter

const FLOOR = preload("res://floor.tscn")

var all_floors:Array[floor] = []
var floors :Array[floor] = []

var room_count = 0
var current_room = 0
var floor_width = 10
var last_room_final_pos:floor = null
var room_length = 4

func _ready() -> void:

	var inst_floor = FLOOR.instantiate() as floor
	inst_floor.floor_dir = randi_range(0,2)
	inst_floor.room_number = room_count
	add_child(inst_floor)
	inst_floor.spawn_walls()
	
	spawn_next_floor()
	#spawn_walls()

func spawn_next_floor() -> void:
	floors.clear()

	for i in range(room_length):
	
		var inst_floor = FLOOR.instantiate() as floor
		inst_floor.floor_dir = randi_range(0,2)
		
		room_count += 1
		inst_floor.room_number = room_count
		add_child(inst_floor)
		
		inst_floor.player_is_here.connect(update_player_location)
		
		## First tile
		if floors.size() == 0:
			
			if last_room_final_pos == null:
				
				inst_floor.position = (Vector3.ZERO)  + Vector3(0,0,floor_width)
				inst_floor.floor_dir = floor.floor_dir_type.Forward
				
			else:
				spawn_room(inst_floor, last_room_final_pos)
				spawn_walls_single(inst_floor, last_room_final_pos)

			floors.append(inst_floor)
			all_floors.append(inst_floor)
			
			if last_room_final_pos != null:
				spawn_walls_single(inst_floor, last_room_final_pos)
			continue

		floors.append(inst_floor)
		all_floors.append(inst_floor)
		
		spawn_room(inst_floor, floors[i-1])
		spawn_walls_single(inst_floor, floors[i-1])
		
		if i == room_length-1:
			last_room_final_pos = floors[i]
			print("hello")

func spawn_room(inst_floor:floor,prev_room: floor) -> void:
	match inst_floor.floor_dir:

		floor.floor_dir_type.Left:
				
			inst_floor.position = prev_room.position + Vector3(floor_width,0,0)
			
			if prev_room.floor_dir == floor.floor_dir_type.Right:
				inst_floor.position = prev_room.position + Vector3(0,0,floor_width)
				inst_floor.floor_dir = floor.floor_dir_type.Forward

		floor.floor_dir_type.Right:

			inst_floor.position = prev_room.position + Vector3(-floor_width,0,0)
			
			if prev_room.floor_dir == floor.floor_dir_type.Left:
				inst_floor.position = prev_room.position + Vector3(0,0,floor_width)
				inst_floor.floor_dir = floor.floor_dir_type.Forward

		floor.floor_dir_type.Forward:
			inst_floor.position = prev_room.position + Vector3(0,0,floor_width)

func spawn_walls_single(inst_floor: floor, prev_floor:floor) -> void:

	if inst_floor.floor_dir == floor.floor_dir_type.Forward:

		if prev_floor.floor_dir == floor.floor_dir_type.Forward:
			prev_floor.walls(floor.floor_dir_type.Left)
			prev_floor.walls(floor.floor_dir_type.Right)
			
		elif prev_floor.floor_dir == floor.floor_dir_type.Left:
			prev_floor.walls(floor.floor_dir_type.Left)
			prev_floor.walls(floor.floor_dir_type.Back)
			
		elif prev_floor.floor_dir == floor.floor_dir_type.Right:
			prev_floor.walls(floor.floor_dir_type.Right)
			prev_floor.walls(floor.floor_dir_type.Back)

	elif inst_floor.floor_dir == floor.floor_dir_type.Left:
		if prev_floor.floor_dir == floor.floor_dir_type.Forward:
			prev_floor.walls(floor.floor_dir_type.Forward)
			prev_floor.walls(floor.floor_dir_type.Right)

		elif prev_floor.floor_dir == floor.floor_dir_type.Left:
			prev_floor.walls(floor.floor_dir_type.Forward)
			prev_floor.walls(floor.floor_dir_type.Back)

	elif inst_floor.floor_dir == floor.floor_dir_type.Right:
		if prev_floor.floor_dir == floor.floor_dir_type.Forward:
			prev_floor.walls(floor.floor_dir_type.Forward)
			prev_floor.walls(floor.floor_dir_type.Left)

		elif prev_floor.floor_dir == floor.floor_dir_type.Right:
			prev_floor.walls(floor.floor_dir_type.Forward)
			prev_floor.walls(floor.floor_dir_type.Back)

func update_player_location(val:int) -> void:
	current_room = val
	room_counter.text = "[wave]Rooms: "+ str(current_room)
	
	#print("I am in room:", val)
	room_length = 2
	
	if current_room%2 == 0 and all_floors[all_floors.size() -1].room_number <= current_room+room_length:
		spawn_next_floor()
		
		if current_room > 6:
			remove_rooms()

	if current_room%2 == 0:
		character_body_3d.camera_pivot_inst.change_rotation()

func remove_rooms() -> void:
	var floor_inst : Array[floor] = all_floors
	
	all_floors = all_floors.slice(2)
	
	for floor in floor_inst.slice(0,2):
		
		#print("room number for deleting ",floor.room_number)
		floor.queue_free()
