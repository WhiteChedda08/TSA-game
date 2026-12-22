extends Node3D
@onready var animation_player_2: AnimationPlayer = $AnimationPlayer2

signal _lock_camera(locking:bool)
signal _lock_movement(locking:bool)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player_2.play("Loading")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
