extends CharacterBody2D


@export_group("Movement")
@export var speed : int
@export_group("Knockback")
@export var rayLength : int
@export var knockbackDecreaseX : int
@export var knockbackIncreaseY : int
@export var knockbackDecreaseOnBounce : Vector2
@export_group("Casting")
@export var spell : PackedScene

@onready var xRay := $XRay
@onready var yRay := $YRay

var knockback := Vector2.ZERO
var isKinetic := false
var appliedKnockbackX : bool
var appliedKnockbackY : bool

func _ready() -> void:
	_apply_knockback(Vector2(0, 200))

func _apply_knockback(newKnockback: Vector2) -> void:
	if newKnockback.x == 0:
		appliedKnockbackX = false
	else:
		appliedKnockbackX = true
	if newKnockback.y == 0:
		appliedKnockbackY = false
	else:
		appliedKnockbackY = true
	
	knockback = newKnockback
	isKinetic = true

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("space"):
		var newSpell := spell.instantiate()
		newSpell.position = global_position
		add_child(newSpell)
		newSpell._shoot(Vector2(1, 0))

func _process(_delta: float) -> void:
	if knockback.x > 0:
		xRay.target_position.x = rayLength
	elif knockback.x < 0:
		xRay.target_position.x = -rayLength
	if knockback.y > 0:
		yRay.target_position.y = rayLength
	elif knockback.y < 0:
		yRay.target_position.y = -rayLength

func _physics_process(_delta: float) -> void:
	if xRay.is_colliding():
		knockback.x *= -1
	if yRay.is_colliding():
		knockback.y *= -1
	
	if isKinetic:
		print(appliedKnockbackX, appliedKnockbackY)
		if appliedKnockbackX:
			if knockback.x > 0:
				knockback.x -= knockbackDecreaseX
			else:
				knockback.x += knockbackDecreaseX
		if appliedKnockbackY:
			knockback.y += knockbackIncreaseY
		
		velocity = knockback
		
		if abs(knockback.x) < 100:
			knockback.x = 0
		if knockback == Vector2.ZERO:
			isKinetic = false
			velocity = Vector2.ZERO
	else:
		var axisX := Input.get_axis("a", "d")
		if axisX and not isKinetic:
			velocity.x = axisX * speed
		else:
			velocity.x = 0

	move_and_slide()
