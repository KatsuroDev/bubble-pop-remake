class_name Input2DComponent
extends Node

var move_direction: Vector2 = Vector2.ZERO
var shoot_pressed := false
var kys_pressed := false

func update() -> void:
	move_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	shoot_pressed = Input.is_action_just_pressed("shoot")
	kys_pressed = Input.is_action_just_pressed("kys")
