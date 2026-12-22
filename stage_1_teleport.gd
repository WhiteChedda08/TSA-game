extends Area3D
@onready var player: CharacterBody3D = $"../player"
@onready var loading_animation: AnimationPlayer = $"../LoadingAnimation"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	loading_animation.play("Transition")
	await get_tree().create_timer(2).timeout
	get_tree().change_scene_to_file("res://grid.tscn")
