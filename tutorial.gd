extends Node3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animation_player_2: AnimationPlayer = $AnimationPlayer2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	emit_signal("_lock_camera", true)
	await get_tree().create_timer(1.5).timeout
	animation_player_2.play("BootUp")
	await get_tree().create_timer(9).timeout
	animation_player.play("WakeUp")
	await get_tree().create_timer(5).timeout
	emit_signal("_lock_camera", false)
	await get_tree().create_timer(5).timeout
	animation_player_2.play("CautionFlash")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
