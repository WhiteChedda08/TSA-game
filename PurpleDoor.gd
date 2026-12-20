extends Area3D
@onready var purple_door_animation: AnimationPlayer = $"../PurpleDoorAnimation"


func _ready():
	pass

func _on_body_entered(body: Node3D) -> void:
	purple_door_animation.play("DoorAnimations/PurpleDoorOpen")
	

func _on_body_exited(body: Node3D) -> void:
	purple_door_animation.play("DoorAnimations/PurpleDoorClose")
