extends Area3D
@onready var player: CharacterBody3D = $"../player"
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"




func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is CharacterBody3D:
		animation_player.play("GreenDoorOpen")
