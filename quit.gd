extends Button

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"


func _on_pressed() -> void:
	animation_player.play("FadeIn")
	await get_tree().create_timer(1).timeout
	get_tree().quit()
