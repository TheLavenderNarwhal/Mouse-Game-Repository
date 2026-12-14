extends Area3D

@export var player_group: StringName = &"player"

var player_inside := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node3D) -> void:
	print("Body entered: ", body.name, " | in group: ", body.is_in_group(player_group))
	if body.is_in_group(player_group):
		player_inside = true

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group(player_group):
		player_inside = false

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		print("Interact pressed | player_inside = ", player_inside)
		if player_inside:
			get_tree().change_scene_to_file("res://main_menu_end.tscn")
