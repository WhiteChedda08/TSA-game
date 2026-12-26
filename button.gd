extends Button
@onready var audio_stream_player_3d_5: AudioStreamPlayer3D = $"../../AudioStreamPlayer3D5"
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var audio_stream_player_3d_6: AudioStreamPlayer3D = $"../../AudioStreamPlayer3D6"
@onready var audio_stream_player_3d_3: AudioStreamPlayer3D = $"../../AudioStreamPlayer3D3"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_mouse_entered() -> void:
	audio_stream_player_3d_5.play()

func _on_pressed() -> void:
	audio_stream_player_3d_6.play()
	animation_player.play("FadeIn")
	audio_stream_player_3d_3.play()
	await get_tree().create_timer(2).timeout
	get_tree().change_scene_to_file("res://StartFall.tscn")
