## Player.gd
## First-person player controller.
## Handles WASD movement, mouse look, gravity, jumping, and interaction raycasting.
extends CharacterBody3D

## ─── Movement ───────────────────────────────────────────────────────────────────
@export var move_speed: float = 5.0
@export var sprint_speed: float = 8.0
@export var jump_velocity: float = 4.5
@export var mouse_sensitivity: float = 0.002

## ─── Interaction ────────────────────────────────────────────────────────────────
@export var interaction_distance: float = 3.0

## ─── Node References ────────────────────────────────────────────────────────────
@onready var camera: Camera3D = $CameraPivot/Camera3D
@onready var camera_pivot: Node3D = $CameraPivot
@onready var interaction_ray: RayCast3D = $CameraPivot/Camera3D/InteractionRay

## ─── Internal State ─────────────────────────────────────────────────────────────
var _gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

## ─── Lifecycle ──────────────────────────────────────────────────────────────────
func _ready() -> void:
	# Capture mouse for FPS look
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	# Configure interaction ray
	if interaction_ray:
		interaction_ray.target_position = Vector3(0, 0, -interaction_distance)
		interaction_ray.enabled = true

func _unhandled_input(event: InputEvent) -> void:
	# ── Mouse Look ──
	if event is InputEventMouseMotion:
		# Rotate body left/right
		rotate_y(-event.relative.x * mouse_sensitivity)
		# Rotate camera pivot up/down, clamped to avoid flipping
		camera_pivot.rotate_x(-event.relative.y * mouse_sensitivity)
		camera_pivot.rotation.x = clampf(camera_pivot.rotation.x, -PI / 2.0, PI / 2.0)

	# ── Escape to release / recapture mouse ──
	if event.is_action_pressed("pause"):
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	# ── Interaction ──
	if event.is_action_pressed("interact"):
		_try_interact()

func _physics_process(delta: float) -> void:
	# ── Gravity ──
	if not is_on_floor():
		velocity.y -= _gravity * delta

	# ── Jump ──
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# ── Movement Direction ──
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	var speed := move_speed

	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()

## ─── Interaction ────────────────────────────────────────────────────────────────
func _try_interact() -> void:
	if not interaction_ray or not interaction_ray.is_colliding():
		return

	var collider = interaction_ray.get_collider()
	if collider and collider.has_method("interact"):
		collider.interact()
		print("[Player] Interacted with: ", collider.name)
