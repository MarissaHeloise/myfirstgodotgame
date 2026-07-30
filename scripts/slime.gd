extends Node2D

const SPEED = 50.0

var direction = 1

@onready var ray_cast_right = $RayCast_Right
@onready var ray_cast_left = $RayCast_Left
@onready var animation_sprite = $AnimatedSprite2D

# func _ready():
# 	ray_cast_right.enabled = true
# 	ray_cast_left.enabled = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if ray_cast_right.is_colliding():
		direction = -1
	elif ray_cast_left.is_colliding():
		direction = 1

	animation_sprite.flip_h = direction == -1
	# animation_sprite.play("slime_walk")
	position.x += direction * SPEED * delta
	
	