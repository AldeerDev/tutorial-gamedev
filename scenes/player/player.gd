extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED: float = 200.0
const GRAVITY: float = 980.0
const JUMP_PWR: float = -400.0

func _ready() -> void:
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	
	if direction < 0:
		sprite.flip_h = true
	elif direction > 0:
		sprite.flip_h = false
	
	
	velocity.x = direction * SPEED
	
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_PWR
	
	move_and_slide() 
