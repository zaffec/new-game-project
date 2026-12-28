# DISCLAIMER : very little code is written by ai , if done so i will comment it as done with ai and i really try to understand it.
# I used ai to help me fix problems telling it explicitely not to write code but guidin me to fix my problems

extends CharacterBody2D


#constants : cannot be modified in code (i think)
#variables : can be modified in code (pretty sure)
#for gravity go into project then settings then search gravity and you can change the value there


@onready var stamina_bar: ProgressBar = get_node("../CanvasLayer/StaminaBar")
@onready var deadlytiles : TileMapLayer = $"../DeadlyTiles"


#movement defining
const SPEED = 150.0
const JUMP_VELOCITY = -220.0

#stamina defining
const MAX_STAMINA = 5500
const DASH_STAMINA_COST = 700
const DOUBLE_JUMP_STAMINA_COST = 450

var stamina = MAX_STAMINA

#double jump defining
const DOUBLE_JUMP_COOLDOWN_TIME = 0.7 

var can_double_jump = true
var double_jump_active = false
var double_jump_cooldown_timer = DOUBLE_JUMP_COOLDOWN_TIME

#shielding defining
const SHIELD_GRAVITY = 600

#dash defining
const DASH_SPEED = 300
const DASH_LENGTH = 0.3
const DASH_COOLDOWN_TIME = 0.7

var can_dash = true 
var dash_active = false
var dash_length = 0
var dash_cooldown_timer = 0


# Crates defining
const MAX_CRATE_VELOCITY = 120
const PUSH_FORCE = 20


func _process(_delta: float) -> void:
	stamina_bar.value = stamina

func _ready() -> void:
	respawn()
	Transition.fade_in()
	
	

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		if velocity.y > 0:
			$Sprite2D.play("Jumping")
		else:
			$Sprite2D.play("Falling")
		
	else:
		can_double_jump = true

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	var dashing := Input.is_action_just_pressed("dash") #key "dash" -> D
	var double_jumping := Input.is_action_just_pressed("ui_accept") and not is_on_floor()
	var shielding := Input.is_action_pressed("shield")
	
	#defines if the player can double jump or not 
	if double_jumping and can_double_jump == true and stamina > DOUBLE_JUMP_STAMINA_COST:
		double_jump_active = true
		can_double_jump = false
		double_jump_cooldown_timer = DASH_COOLDOWN_TIME
		velocity.y = JUMP_VELOCITY
		stamina -= DOUBLE_JUMP_STAMINA_COST
	
	if double_jump_active == true:
		if double_jump_cooldown_timer > 0:
			double_jump_cooldown_timer -= delta
			can_double_jump = false
		else:
			double_jump_active = false

	
	
	#defines if the player can dash or not
	if dashing and can_dash == true and stamina > DASH_STAMINA_COST:
		dash_active = true
		can_dash = false
		dash_cooldown_timer = DASH_COOLDOWN_TIME
		dash_length = DASH_LENGTH
		
	
	if can_dash == false:
		if dash_cooldown_timer > 0:
			dash_cooldown_timer -= delta
			can_dash = false
		else:
			can_dash = true
			dash_active = false
			
		
	if direction:
		if dash_active == true: 
			if dash_length > 0:
				dash_length -= delta
				velocity.x = direction * DASH_SPEED
				$Sprite2D.play("Dashing")
			else:
				dash_active = false
				stamina -= DASH_STAMINA_COST
		
		else:
			velocity.x = direction * SPEED
			if is_on_floor() and not is_on_wall():
				$Sprite2D.play("Walking")
			else:
				pass
	
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		$Sprite2D.play("Idle")
	
	if shielding == true:
			velocity.x = 0
			velocity.y = SHIELD_GRAVITY
			$Sprite2D.play("Shielding")
	else:
		pass
			
	if direction == -1:
		$Sprite2D.flip_h = true
	elif direction == 1:
		$Sprite2D.flip_h = false
	else :
		pass
		
	if GameManager.mushroom_touched == true:
		velocity.y = -400
		GameManager.mushroom_touched = false

	#if not is_on_floor() and shielding == false:
		#$Sprite2D.play("Falling")
	
	move_and_slide()
	
	#touching deadly elements ( code modified by ai after struggling for 45+ mins)
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		if collision.get_collider() == deadlytiles:
			get_node("Camera2D").cam_shake()
			death()
		if collision.get_collider().is_in_group("Crates") and abs(collision.get_collider().get_linear_velocity().x) < MAX_CRATE_VELOCITY:
			collision.get_collider().apply_central_impulse(collision.get_normal()*-PUSH_FORCE)
		else:
			pass
	
	
	#stamina 
	
	if dash_active == false and double_jump_active == false and stamina < MAX_STAMINA: 
		stamina += 1.5
	else:
		pass
	
	if is_on_floor() and abs(velocity.x) > 10:
		$CPUParticles2D.emitting = true
	else:
		$CPUParticles2D.emitting = false

func death():
	set_physics_process(false)
	Transition.fade_out()
	await Transition.fade_completed
	respawn()
	Transition. fade_in()
	
	
func respawn():
	global_position = GameManager.respawn_pos
	set_physics_process(true)
	

#when no more time left
#func on_timer_timeout():
	#timout_options()
	
