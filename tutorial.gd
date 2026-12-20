extends Node3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	emit_signal("can_move", false)
	emit_signal("_lock_camera", true)
	animation_player.play("WakeUp")
	await get_tree().create_timer(5).timeout
	emit_signal("_lock_camera", false)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
