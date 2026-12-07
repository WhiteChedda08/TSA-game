extends Button
@onready var play: Button = $"."
const GRID_CENTER = preload("uid://ncsnn3lvmpqy")




func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://Grid_Center.tscn")


func _on_fade_timer_timeout() -> void:
	pass # Replace with function body.
