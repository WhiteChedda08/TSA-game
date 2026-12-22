extends Node3D
@onready var loading_animation: AnimationPlayer = $LoadingAnimation


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loading_animation.play("Loading")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_stage_1_teleport_area_entered(area: Area3D) -> void:
	pass # Replace with function body.
