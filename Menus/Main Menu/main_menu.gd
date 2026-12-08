extends Node2D

func _on_start_pressed():
	get_tree().change_scene_to_file("res://Mouse Game.tscn")

func _on_quit_pressed():
	get_tree().quit()

func _on_credits_pressed():
	get_tree().change_scene_to_file("res://Menus/Credits/credits.tscn")
