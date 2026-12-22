extends Node3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animation_player_2: AnimationPlayer = $AnimationPlayer2

signal _lock_camera(locking:bool)
signal _lock_movement(locking:bool)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_lock_camera.emit(true)
	_lock_movement.emit(true)
	animation_player_2.play("BootUp")
	await get_tree().create_timer(9).timeout
	animation_player.play("WakeUp")
	await get_tree().create_timer(10).timeout
	_lock_camera.emit(false)
	_lock_movement.emit(false)
	animation_player_2.play("CautionFlash")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
