extends Button
@onready var play: Button = $"."
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var color_rect: ColorRect = $"../ColorRect"
const GRID_CENTER = preload("uid://ncsnn3lvmpqy")

func _on_pressed() -> void:
	animation_player.play("FadeIn")
	await get_tree().create_timer(2).timeout
	get_tree().change_scene_to_file("res://StartFall.tscn")
