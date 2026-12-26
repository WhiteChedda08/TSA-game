extends Node3D

var settings = {
	keybinds = {
		forward = KEY_W,
		backward = KEY_S,
		left = KEY_A,
		right = KEY_D,
		crouch = KEY_CTRL,
		sprint = KEY_SHIFT,
		jump = KEY_SPACE,
		dash = KEY_Q
	}
}

func findFirstChildOfClass(parent, type_name: String):
	for child in parent.find_children("*", type_name):
		return child
	return null

@onready var root: Node = get_tree().current_scene
@onready var main: Node = root.get_node("MainNode")
##@onready var player: CharacterBody3D  = main.get_node("MainPlayer")

func _ready():
	pass
