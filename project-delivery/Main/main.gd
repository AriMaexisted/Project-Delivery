extends Node2D

var manualPage = 0
@onready var manualSprite := $Manual/Panel/ManualSprite

#func _process(delta: float) -> void:
	#if insideInput and Input.is_action_pressed("click"):
		#print("Hello")
	#else:
		#print("bye")

func _on_sub_viewport_container_mouse_entered() -> void:
	Global.controllingBox = true

func _on_sub_viewport_container_mouse_exited() -> void:
	Global.controllingBox = false

func _on_previous_pressed() -> void:
	manualPage -= 1
	updateManualPage()

func _on_next_pressed() -> void:
	manualPage += 1
	updateManualPage()
	
func updateManualPage():
	if manualPage < 0:
		manualPage = manualSprite.sprite_frames.get_frame_count("default") - 1
	if manualPage >= manualSprite.sprite_frames.get_frame_count("default"):
		manualPage = 0
	manualSprite.frame = manualPage

@onready var tabs := [$Notebook, $Manual]



func _on_tab_bar_tab_changed(tab: int) -> void:
	print(tab)
	for ntab in tabs:
		ntab.visible = false
	tabs[tab].visible = true
