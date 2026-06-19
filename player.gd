class_name Player
extends CharacterBody2D

@onready var input_component: Input2DComponent = $Input2DComponent
@onready var movement_component: Movement2DComponent = $Movement2DComponent
@onready var shooter_component: Shooter2DComponent = $Shooter2DComponent


func _ready() -> void:
	pass
	

func _physics_process(delta: float) -> void:
	input_component.update()
	
	if input_component.shoot_pressed:
		var shooting_direction = global_position.direction_to(get_global_mouse_position())
		shooter_component.shoot(position + shooting_direction * 4, shooting_direction)
	
	movement_component.direction = input_component.move_direction
	movement_component.move(delta)
