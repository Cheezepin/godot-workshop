extends CharacterBody2D


const SPEED = 350.0
const JUMP_VELOCITY = -600.0

var a : AnimatedSprite2D
@export var health : float = 3.0

func _ready() -> void:
	a = get_node("AnimatedSprite2D")

func _physics_process(delta: float) -> void:
	var curr_anim = a.animation
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		a.animation = "jump"
	
	# Short hop
	if Input.is_action_just_released("ui_accept") and velocity.y < JUMP_VELOCITY * 0.25:
		velocity.y = JUMP_VELOCITY * 0.25

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = move_toward(velocity.x, direction*SPEED, SPEED*10.0*delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED*5.0*delta)

	move_and_slide()
	
	# animation handling
	if(is_on_floor()):
		if(abs(velocity.x) > 0.3):
			a.animation = "run"
		else:
			a.animation = "idle"
	elif(a.animation != "jump"):
		a.animation = "fall"
	
	if(a.animation != curr_anim): a.play()
	
	if(velocity.x > 0.1):  a.scale = Vector2(1, 1)
	if(velocity.x < -0.1): a.scale = Vector2(-1, 1)
	
