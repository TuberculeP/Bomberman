extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 100.0
const GRID_DIM = 16.0

var action_buffer: Array[String] = []

signal request_bomb

# il faudra ajouter un buffer des keyup pour garder un truc fluide quand on mash haut gauche par exemple
# le snap to grid ici est identique au projet typescript donc c'est ok

func get_vector_from_action_buffer() -> Vector2:
	var direction = action_buffer[-1] if !!action_buffer.size() else null
	match direction:
		"left": return Vector2(-1, 0)
		"right": return Vector2(1, 0)
		"up": return Vector2(0, -1)
		"down": return Vector2(0, 1)
		_: return Vector2(0, 0)
	


func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	var direction = get_vector_from_action_buffer()
	
	if direction.x:
		position.y = round(position.y / GRID_DIM) * GRID_DIM
		velocity.x = direction.x * SPEED
		animated_sprite_2d.flip_h = direction.x < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if direction.y:
		position.x = round(position.x / GRID_DIM) * GRID_DIM
		velocity.y = direction.y * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)
	
	if Input.is_action_just_pressed("place_bomb"):
		request_bomb.emit(round(position.x / GRID_DIM) * GRID_DIM, round(position.y / GRID_DIM) * GRID_DIM)

	move_and_slide()

# Updates buffer
func _input(event):
	for action in ["left", "right", "up", "down"]:
		if Input.is_action_just_pressed(action):
			action_buffer = action_buffer.filter(func(x): return x != action)
			action_buffer.append(action)
		if Input.is_action_just_released(action):
			action_buffer = action_buffer.filter(func(x): return x != action)
