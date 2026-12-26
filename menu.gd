extends Node3D

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D
@onready var audio_stream_player_3d_2: AudioStreamPlayer3D = $AudioStreamPlayer3D2
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var color_rect_2: ColorRect = $ColorRect2
@onready var color_rect_3: ColorRect = $ColorRect3
@onready var panel_window_preview: Sprite2D = $PanelWindowPreview

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	panel_window_preview.visible = false
	audio_stream_player_3d.play()
	audio_stream_player_3d_2.play()
	animation_player.play("Turn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	pass # Replace with function body.


func _on_button_mouse_entered() -> void:
	pass # Replace with function body.
