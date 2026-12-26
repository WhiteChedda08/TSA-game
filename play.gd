extends Button
@onready var play: Button = $"."
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var color_rect: ColorRect = $"../ColorRect"
@onready var audio_stream_player_3d_3: AudioStreamPlayer3D = $"../AudioStreamPlayer3D3"
@onready var audio_stream_player_3d_5: AudioStreamPlayer3D = $"../AudioStreamPlayer3D5"
@onready var audio_stream_player_3d_6: AudioStreamPlayer3D = $"../AudioStreamPlayer3D6"
@onready var color_rect_2: ColorRect = $"../ColorRect2"
@onready var color_rect_3: ColorRect = $"../ColorRect3"
@onready var panel_window_preview: Sprite2D = $"../PanelWindowPreview"

const GRID_CENTER = preload("uid://ncsnn3lvmpqy")

func _on_pressed() -> void:
	panel_window_preview.visible = true
	audio_stream_player_3d_6.play()
	

func _on_mouse_entered() -> void:
	audio_stream_player_3d_5.play()
