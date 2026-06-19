class_name Shooter2DComponent 
extends Node

@export var bullet_scene: PackedScene


func _ready() -> void:
	assert(bullet_scene != null, "Must have bullet scene")
	var bullet_instance = bullet_scene.instantiate()
	assert(bullet_instance is Area2D, "Invalid bullet scene")
	assert(bullet_instance.find_child("Movement2DComponent") != null, "Missing movement component in bullet scene")
	bullet_instance.queue_free()


func shoot(position:Vector2, direction: Vector2) -> void:
	var bullet_instance: Area2D = bullet_scene.instantiate()
	bullet_instance.position = position
	bullet_instance.direction = direction
	get_tree().root.get_child(0).add_child(bullet_instance)
