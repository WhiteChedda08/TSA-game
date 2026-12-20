extends Area3D
@onready var green_door_animation: AnimationPlayer = $"../GreenDoorAnimation"


func _ready():
	pass

func _on_body_entered(body: Node3D) -> void:
	green_door_animation.play("GreenDoorOpen")
	

func _on_body_exited(body: Node3D) -> void:
	green_door_animation.play("GreenDoorClose")
