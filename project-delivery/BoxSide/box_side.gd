class_name BoxSide
extends MeshInstance3D

const TEMPBADGE:Texture2D = preload("res://icon.svg")

func addItem():
	var item := Sprite2D.new()
	item.texture = TEMPBADGE
	item.rotation = randf_range(-180.0, 180)
	item.position = Vector2(randf_range(64, 448.0), randf_range(64, 448.0))
	$SubViewport.add_child(item)

func tempSetText(text:String):
	$Label.text = text
