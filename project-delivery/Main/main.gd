extends Node2D

var insideInput = false

#func _process(delta: float) -> void:
	#if insideInput and Input.is_action_pressed("click"):
		#print("Hello")
	#else:
		#print("bye")

func _on_sub_viewport_container_mouse_entered() -> void:
	insideInput = true


func _on_sub_viewport_container_mouse_exited() -> void:
	insideInput = false
