extends Node2D

var manualPage = 0
@onready var manualSprite := $Manual/Panel/ManualSprite

@onready var tabs := [$Notebook, $Manual]

const boxBounds := Rect2(780, 220, 1000, 1000)

func _process(delta: float) -> void:
	if (boxBounds.has_point(get_global_mouse_position())):
		Global.controllingBox = true
	else:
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

func _on_tab_bar_tab_changed(tab: int) -> void:
	print(tab)
	for ntab in tabs:
		ntab.visible = false
	tabs[tab].visible = true


func _on_up_button_down() -> void:
	Global.boxDiff = Quaternion(Vector3.RIGHT, PI/2.0) * Global.boxDiff

func _on_down_button_down() -> void:
	Global.boxDiff = Quaternion(Vector3.RIGHT, -PI/2.0) * Global.boxDiff

func _on_left_button_down() -> void:
	Global.boxDiff = Quaternion(Vector3.UP, PI/2.0) * Global.boxDiff

func _on_right_button_down() -> void:
	Global.boxDiff = Quaternion(Vector3.UP, -PI/2.0) * Global.boxDiff

func _on_cc_button_down() -> void:
	Global.boxDiff = Quaternion(Vector3.BACK, PI/2.0) * Global.boxDiff

func _on_rc_button_down() -> void:
	Global.boxDiff = Quaternion(Vector3.BACK, -PI/2.0) * Global.boxDiff
	
	

@onready var stampAnimation:AnimationPlayer = $Stamps/AnimationPlayer
@onready var stampCloseButton:Button = $Stamps/Close
@onready var stampOpenButton:Button = $Stamps/Open

func _on_close_pressed() -> void:
	closeStampTray()
	
func _on_open_pressed() -> void:
	openStampTray()
	
func openStampTray():
	stampAnimation.play("StampTrayOpen")
	stampCloseButton.show()
	stampOpenButton.hide()
	
func closeStampTray():
	stampAnimation.play("StampTrayClose")
	stampCloseButton.hide()
	stampOpenButton.show()
	
