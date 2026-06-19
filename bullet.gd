class_name Bullet
extends Area2D

@onready var movement_component: Movement2DComponent = $Movement2DComponent
var direction := Vector2.ZERO


func _ready() -> void:
	movement_component.direction = direction


func _physics_process(delta: float) -> void:
	movement_component.move(delta)
