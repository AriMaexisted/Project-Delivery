extends Node3D

var rotating = false

var foo = 0
var target:Vector3

@onready var box:CharacterBody3D = $Box

func _ready() -> void:
	target = box.global_rotation

func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("up")):
		target.x -= PI/2
	if(Input.is_action_just_pressed("down")):
		target.x += PI/2
	if(Input.is_action_just_pressed("left")):
		target.y -= PI/2
	if(Input.is_action_just_pressed("right")):
		target.y += PI/2
	if(Input.is_action_just_pressed("clock")):
		target.z -= PI/2
	if(Input.is_action_just_pressed("counterclock")):
		target.z += PI/2
	var step = 1.0 - exp(-15.0 * delta)
	box.global_rotation.x = lerp_angle(box.global_rotation.x, target.x, step)
	box.global_rotation.y = lerp_angle(box.global_rotation.y, target.y, step)
	box.global_rotation.z = lerp_angle(box.global_rotation.z, target.z, step)
	
	#if(target.is_equal_approx(box.global_rotation)):
	#	print("ah")
	#	box.global_rotation = target.posmod(TAU).snapped(Vector3(PI/2,PI/2,PI/2))
	#	target = target.posmod(TAU).snapped(Vector3(PI/2,PI/2,PI/2))
	print(box.global_rotation)
	#print(box.global_rotation / (PI/2))
	
	#if(Input.is_action_just_pressed("click")):
	#	rotating = true
	#	prevMousPos = get_viewport().get_mouse_position()
	#if(Input.is_action_just_released("click")):
	#	rotating = false
	#	
	#if(rotating):
	#	nextMousPos = get_viewport().get_mouse_position()
		#$AnimatableBody3D.rotate_y((nextMousPos.x - prevMousPos.x) * .5 * delta)
		#$AnimatableBody3D.rotate_z(-(nextMousPos.y - prevMousPos.y) * .5 * delta)
		
		#$AnimatableBody3D.rotate_y(1)
		#$AnimatableBody3D.rotate_z(2)
	#$AnimatableBody3D.rotation_degrees += Vector3(0,0,1)
	
	#var dirVector := Input.get_vector("up", "down", "left", "right")*0.5
	#var dirVector := Input.get_vector("left", "right", "up", "down")*0.5
	#if(foo == 5):
	#	print(box.rotation)
	#	foo = 0
	#else:
	#	foo += 1
	#$AnimatableBody3D.rotation_degrees.z += 1
	#	prevMousPos = nextMousPos
#
	#$AnimatableBody3D.rotate_y(1)
	#$AnimatableBody3D.rotate_z(1)
	
	
	#box.rotation += Vector3(dirVector.y, dirVector.x, 0)*delta
