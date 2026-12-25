extends CharacterBody3D

@export var walk_speed := 4.8
@export var run_speed := 7.5
@export var jump_velocity := 5.2
@export var mouse_sensitivity := 0.004
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var camera_pivot: Node3D
var camera_pitch := -0.18

func _ready() -> void:
    camera_pivot = get_node("CameraPivot")
    for action in ["move_forward", "move_back", "move_left", "move_right", "jump", "run"]:
        if not InputMap.has_action(action):
            InputMap.add_action(action)
    _bind_key("move_forward", KEY_W)
    _bind_key("move_back", KEY_S)
    _bind_key("move_left", KEY_A)
    _bind_key("move_right", KEY_D)
    _bind_key("jump", KEY_SPACE)
    _bind_key("run", KEY_SHIFT)

func _bind_key(action: String, keycode: Key) -> void:
    var event := InputEventKey.new()
    event.physical_keycode = keycode
    InputMap.action_add_event(action, event)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventScreenDrag and event.position.x > get_viewport().size.x * 0.38:
        _rotate_camera(event.relative)
    elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
        _rotate_camera(event.relative)

func _rotate_camera(relative: Vector2) -> void:
    camera_pivot.rotation.y -= relative.x * mouse_sensitivity
    camera_pitch = clamp(camera_pitch - relative.y * mouse_sensitivity, -0.75, 0.22)
    camera_pivot.rotation.x = camera_pitch

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta
    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = jump_velocity
    var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var forward := -camera_pivot.global_basis.z
    var right := camera_pivot.global_basis.x
    forward.y = 0
    right.y = 0
    forward = forward.normalized()
    right = right.normalized()
    var direction := (right * input_dir.x + forward * -input_dir.y).normalized()
    var speed := run_speed if Input.is_action_pressed("run") else walk_speed
    if direction.length() > 0.05:
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
        rotation.y = lerp_angle(rotation.y, atan2(direction.x, direction.z), delta * 10.0)
    else:
        velocity.x = move_toward(velocity.x, 0.0, walk_speed * 5.0 * delta)
        velocity.z = move_toward(velocity.z, 0.0, walk_speed * 5.0 * delta)
    move_and_slide()
