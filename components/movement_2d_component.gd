class_name Movement2DComponent
extends Node

@export var speed := 100.0

var direction: Vector2 = Vector2.ZERO


func move(delta) -> void:
	if get_parent() is CharacterBody2D:
		var parent: CharacterBody2D = get_parent()
		
		direction = direction.normalized()
		
		parent.velocity.x = direction.x * speed
		parent.velocity.y = direction.y * speed
		
		parent.move_and_slide()
	elif get_parent() is Node2D:
		var parent: Node2D = get_parent()
		
		direction = direction.normalized()
		
		parent.position += direction * speed * delta
