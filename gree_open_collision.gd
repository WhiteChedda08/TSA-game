extends CollisionShape3D
@onready var player: CharacterBody3D = $"../../player"
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var open_collision: CollisionShape3D = $"."

var near = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _collide_area_entered(player):
	if player.is_colliding(open_collision):
		near = true
	
	if near == true:
		animation_player.play("GreenDoorOpen")
