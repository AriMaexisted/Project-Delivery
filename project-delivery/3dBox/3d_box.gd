extends Node3D

var rotating = false

var foo = 0

func _process(delta: float) -> void:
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
	
	var dirVector := Input.get_vector("up", "down", "left", "right")*0.5
	if(foo == 5):
		print($AnimatableBody3D.rotation)
		foo = 0
	else:
		foo += 1
	#$AnimatableBody3D.rotation_degrees.z += 1
	#	prevMousPos = nextMousPos
#
	#$AnimatableBody3D.rotate_y(1)
	#$AnimatableBody3D.rotate_z(1)
	
	
	$AnimatableBody3D.rotation += Vector3(0, dirVector.x, dirVector.y)*delta
