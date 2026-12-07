extends Node3D
@export var ending: Area3D

func _ready() -> void:
	print("help")
	ending.area_entered.connect(_on_area_entered)
	print("please")

func _on_area_entered(area):
	print("ahhhh")
	print(area)
	get_tree().change_scene_to_file("res://main_menu_end.tscn")

func _on_end_trigger_area_entered(area: Area3D) -> void:
	print("ahhhh")
	print(area)
	get_tree().change_scene_to_file("res://main_menu_end.tscn")

func _physics_process(delta: float) -> void:
	print(global_position)
	if global_position.z < 0: 
		get_tree().change_scene_to_file("res://main_menu_end.tscn")
