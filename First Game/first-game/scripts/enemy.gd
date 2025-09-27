extends CharacterBody2D
@onready var player: CharacterBody2D = $"../Player"
const SPEED = 80.0
func _physics_process(delta: float) -> void:
	var direction = (player.position - position).normalized()
	velocity = direction * SPEED
	look_at(player.position)
	move_and_slide()
