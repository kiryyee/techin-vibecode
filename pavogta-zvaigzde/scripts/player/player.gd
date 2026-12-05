class_name Player
extends CharacterBody2D
## Isometric 8-direction player movement.
## Other systems (e.g. slow zones) change speed via speed_multiplier.

const BASE_SPEED: float = 100.0
## Vertical movement is squashed to match 2:1 isometric tiles.
const ISO_Y_SCALE: float = 0.5

var speed_multiplier: float = 1.0


func _physics_process(_delta: float) -> void:
	var input_dir: Vector2 = Input.get_vector(
		"move_left", "move_right", "move_up", "move_down"
	)
	velocity = input_dir * BASE_SPEED * speed_multiplier
	velocity.y *= ISO_Y_SCALE
	move_and_slide()