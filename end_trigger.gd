extends Node3D
@export var ending: Area3D

func _ready() -> void:
	print("help")
	ending.body_entered.connect(_on_body_entered)
	print("please")

func _on_body_entered():
	print("ahhhh")
	get_tree().change_scene_to_file("res://main_menu_end.tscn")
