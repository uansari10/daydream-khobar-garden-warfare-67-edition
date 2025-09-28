extends CharacterBody2D
class_name Player

@export var player_name: String = ""
@export var speed: float = 200
@export var max_health: int = 100
@export var damage: int = 10
@export var attack_range: float = 50
@export var attack_speed: float = 1.0

var health: int
const JUMP_VELOCITY = -400.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	# Initialize health
	health = max_health
	_update_health_bar()
	# Optional: spawn at Marker2D on start
	respawn()

func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Horizontal movement
	var direction = Input.get_axis("ui_left", "ui_right")

	if direction == -1:
		sprite.flip_h = true
	elif direction == 1:
		sprite.flip_h = false

	if direction:
		velocity.x = direction * speed
		if velocity.y == 0:
			sprite.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		if velocity.y == 0:
			sprite.play("idle")

	move_and_slide()
	

# --- HEALTH SYSTEM ---
func take_damage(amount: int):
	health -= amount
	if health < 0:
		health = 0
	_update_health_bar()
	if health == 0:
		die()

func heal(amount: int):
	health += amount
	if health > max_health:
		health = max_health
	_update_health_bar()

func _update_health_bar():
	# Update HUD health bar if it exists
	if get_tree().root.has_node("World_1/CanvasLayer/HealthBar"):
		var bar = get_tree().root.get_node("World_1/CanvasLayer/HealthBar") as ProgressBar
		bar.max_value = max_health
		bar.value = health

# --- DEATH & RESPAWN ---
func die():
	respawn()

func respawn():
	# Use the existing Marker2D as spawn point
	if get_tree().root.has_node("World_1/Marker2D"):
		var spawn = get_tree().root.get_node("World_1/Marker2D")
		position = spawn.position
	else:
		position = Vector2.ZERO  # fallback

	# Reset health
	health = max_health
	_update_health_bar()
