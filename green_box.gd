extends CSGBox3D
@onready var green_box: CSGBox3D = $"."
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if(green_box.is_colliding):
		animation_player.play("Open")
	


# Called every frame. 'delta' is the elapsed time
