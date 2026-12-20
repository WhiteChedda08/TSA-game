extends Button

@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var audio_stream_player_3d_4: AudioStreamPlayer3D = $"../AudioStreamPlayer3D4"
@onready var audio_stream_player_3d_5: AudioStreamPlayer3D = $"../AudioStreamPlayer3D5"


func _on_pressed() -> void:
	animation_player.play("FadeIn")
	audio_stream_player_3d_4.play()
	await get_tree().create_timer(1.5).timeout
	get_tree().quit()

func _on_mouse_entered() -> void:
	audio_stream_player_3d_5.play()
