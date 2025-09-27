extends CharacterBody2D

const SPEED := 100.0
const JUMP_VELOCITY := -350.0

var speed_multiplier: float = 1.0
var base_speed: float


@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

# timer for slow effect
var slow_timer: Timer

func _ready() -> void:
	base_speed = SPEED

	# create a timer to handle slow duration cleanly


func _physics_process(delta: float) -> void:
	# Gravity (simple)
	if not is_on_floor():
		velocity.y +=  1000 * delta
	else:
		# Allow jump when on floor
		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY

	# Get the input direction and handle movement/deceleration
	var direction := Input.get_axis("move_left", "move_right")

	# Sprite facing
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	# Animation selection
	if is_on_floor():
		if direction == 0:
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("jumping")

	# Movement applying speed multipliers and slow state

	if abs(direction) > 0.001:
		velocity.x = direction * SPEED
	else:
			# decelerate smoothly toward 0 (frame rate relative)
		velocity.x = move_toward(velocity.x, 0, SPEED * delta)

	# Apply movement
	move_and_slide()

# apply a temporary slow factor for `duration` seconds
