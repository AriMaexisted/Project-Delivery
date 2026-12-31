extends Node3D

var rotating = false

var foo = 0
var target:Quaternion
var zoomScale = 10.0

var mouseSens = 1.2

@onready var camera := $Camera3D
@onready var mouseTarget:Vector3 = camera.position

@onready var box:CharacterBody3D = $Box

var boxSides = []

func _ready() -> void:
	target = box.quaternion
	for child in $Box.get_children():
		if(child is BoxSide):
			boxSides.append(child)

func _process(delta: float) -> void:
	if Global.controllingBox:
		var diff := Quaternion.IDENTITY
		
		if(Input.is_action_just_pressed("up")):
			diff = Quaternion(Vector3.RIGHT, PI/2.0) * diff
		if(Input.is_action_just_pressed("down")):
			diff = Quaternion(Vector3.RIGHT, -PI/2.0) * diff
		if(Input.is_action_just_pressed("left")):
			diff = Quaternion(Vector3.UP, PI/2.0) * diff
		if(Input.is_action_just_pressed("right")):
			diff = Quaternion(Vector3.UP, -PI/2.0) * diff
		if(Input.is_action_just_pressed("clock")):
			diff = Quaternion(Vector3.BACK, -PI/2.0) * diff
		if(Input.is_action_just_pressed("counterclock")):
			diff = Quaternion(Vector3.BACK, PI/2.0) * diff
	
		if diff:
			target = (diff*target).normalized()
		
		var step = 1.0 - exp(-15.0 * delta)
		box.quaternion = box.quaternion.slerp(target, step)
		camera.position = camera.position.lerp(mouseTarget, step)
	
		if(Input.is_action_just_pressed("zoomIn")):
			zoom(-zoomScale)
		if(Input.is_action_just_pressed("zoomOut")):
			zoom(zoomScale)
	
		if(Input.is_action_just_pressed("resetView")):
			camera.position = Vector3(0,0,2)
			mouseTarget = Vector3(0,0,2)
			camera.fov = 75.0
		
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMagnifyGesture:
		if event.factor > 1.0:
			zoom(-zoomScale)
		elif event.factor < 1.0:
			zoom(zoomScale)
			
			
	if event is InputEventMouseMotion and Input.is_action_pressed("rightClick"):
		var mouseMult = (camera.fov/75.0) * 0.001
		mouseTarget.x += -event.relative.x * mouseMult
		mouseTarget.y += event.relative.y * mouseMult
		mouseTarget.x = clampf(mouseTarget.x, -3.0, 3.0)
		mouseTarget.y = clampf(mouseTarget.y, -3.0, 3.0)

func zoom(amount:float):
	$Camera3D.fov += amount

	
