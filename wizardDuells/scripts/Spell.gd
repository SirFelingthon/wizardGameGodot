extends StaticBody2D


@export_group("Movement")
@export var speed : int

var direction : Vector2

func _shoot(newDirection: Vector2):
	direction = newDirection

func _physics_process(_delta: float) -> void:
	position += direction * speed
