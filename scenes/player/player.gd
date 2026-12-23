extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED: float = 200.0

func _ready() -> void:
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	var direction: float = Input.get_axis("move_left", "move_right")
	
	velocity.x = direction * SPEED
	
	move_and_slide()
