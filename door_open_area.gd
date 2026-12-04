extends Area3D
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var open_collision: CollisionShape3D = $OpenCollision
@onready var player: CharacterBody3D = $"../player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _yes():
	if player.is_colliding:
		animation_player.play("Open")
	
