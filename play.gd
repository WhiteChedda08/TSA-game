extends Button
@onready var play: Button = $"."
const GRID_CENTER = preload("uid://ncsnn3lvmpqy")




func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://StartFall.tscn")
