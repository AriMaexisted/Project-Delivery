extends Node3D

var rotating = false

var foo = 0
var target:Quaternion

@onready var box:CharacterBody3D = $Box

func _ready() -> void:
	target = box.quaternion

func _process(delta: float) -> void:
	var diff := Quaternion.IDENTITY
	
	if(Input.is_action_just_pressed("up")):
		diff = Quaternion(Vector3.RIGHT, -PI/2.0) * diff
	if(Input.is_action_just_pressed("down")):
		diff = Quaternion(Vector3.RIGHT, PI/2.0) * diff
	if(Input.is_action_just_pressed("left")):
		diff = Quaternion(Vector3.UP, -PI/2.0) * diff
	if(Input.is_action_just_pressed("right")):
		diff = Quaternion(Vector3.UP, PI/2.0) * diff
	if(Input.is_action_just_pressed("clock")):
		diff = Quaternion(Vector3.BACK, -PI/2.0) * diff
	if(Input.is_action_just_pressed("counterclock")):
		diff = Quaternion(Vector3.BACK, PI/2.0) * diff
	
	if diff:
		target = (diff*target).normalized()
		
	var step = 1.0 - exp(-15.0 * delta)
	box.quaternion = box.quaternion.slerp(target, step)
	
	#if(target != box.rotation):
	#	var diff := target - box.rotation
	#	if(diff.length() < 0.1):
	#		box.rotation += diff
	#	else:
	#		#box.global_rotation = lerp(box.global_rotation, target, step)
	#		box.rotation += diff/5

	
	#if(abs((box.global_rotation - target).length()) < 2.0):
	#	box.global_rotation = target
	
	#if(target == box.global_rotation):
	#	print("ah")
	#	box.global_rotation = target.posmod(TAU).snapped(Vector3(PI/2,PI/2,PI/2))
	#	target = target.posmod(TAU).snapped(Vector3(PI/2,PI/2,PI/2))
	#if(abs(target.x))
	#print(box.global_rotation)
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
