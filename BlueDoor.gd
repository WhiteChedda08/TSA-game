extends Area3D
@onready var blue_door_animation: AnimationPlayer = $"../BlueDoorAnimation"


func _ready():
	pass

func _on_body_entered(body: Node3D) -> void:
	blue_door_animation.play("DoorAnimations/BlueDoorOpen")
	

func _on_body_exited(body: Node3D) -> void:
	blue_door_animation.play("DoorAnimations/BlueDoorClose")
