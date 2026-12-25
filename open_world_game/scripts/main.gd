extends Node3D
## Builds a playable 3D street block. Gameplay objects are 3D; UI is 2D.

func _ready() -> void:
    _make_environment()
    _make_city_block()
    _make_player()
    _make_mobile_ui()

func _make_environment() -> void:
    var world_env := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.72, 0.78, 0.88)
    env.ambient_light_energy = 0.65
    world_env.environment = env
    add_child(world_env)
    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -32, 0)
    sun.light_energy = 1.25
    sun.shadow_enabled = true
    add_child(sun)

func _box(parent: Node3D, node_name: String, pos: Vector3, size: Vector3, color: Color) -> StaticBody3D:
    var body := StaticBody3D.new()
    body.name = node_name
    body.position = pos
    var mesh := MeshInstance3D.new()
    var box_mesh := BoxMesh.new()
    box_mesh.size = size
    mesh.mesh = box_mesh
    var mat := StandardMaterial3D.new()
    mat.albedo_color = color
    mat.roughness = 0.88
    mesh.material_override = mat
    body.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = size
    collision.shape = shape
    body.add_child(collision)
    parent.add_child(body)
    return body

func _make_city_block() -> void:
    _box(self, "Ground", Vector3(0, -0.35, 0), Vector3(100, 0.5, 100), Color(0.24, 0.34, 0.25))
    _box(self, "Road", Vector3(0, -0.07, 0), Vector3(12, 0.12, 100), Color(0.12, 0.13, 0.15))
    for x in [-7.0, 7.0]:
        _box(self, "Sidewalk", Vector3(x, 0.02, 0), Vector3(2, 0.25, 100), Color(0.48, 0.49, 0.47))
    for z in range(-46, 50, 8):
        _box(self, "RoadMarking", Vector3(0, 0.005, z), Vector3(0.18, 0.025, 3.8), Color(0.92, 0.88, 0.68))
    var palette := [Color(0.72,0.62,0.49), Color(0.55,0.63,0.68), Color(0.72,0.72,0.65), Color(0.61,0.53,0.48)]
    for side in [-1, 1]:
        for i in range(6):
            var h := 7.0 + float((i * 7) % 5) * 1.8
            var z := -40.0 + float(i) * 16.0
            _box(self, "Building_%s_%s" % [side, i], Vector3(side * 15.0, h * 0.5 - 0.1, z), Vector3(8, h, 12), palette[i % palette.size()])
            for floor in range(1, int(h / 2.4)):
                for wx in [-2.2, 0.0, 2.2]:
                    var window_mesh := MeshInstance3D.new()
                    var wm := BoxMesh.new()
                    wm.size = Vector3(1.1, 1.0, 0.08)
                    window_mesh.mesh = wm
                    var glass := StandardMaterial3D.new()
                    glass.albedo_color = Color(0.17, 0.29, 0.38)
                    glass.metallic = 0.25
                    glass.roughness = 0.25
                    window_mesh.material_override = glass
                    window_mesh.position = Vector3(side * 15.0 + wx, floor * 2.4 + 0.8, z - 6.06)
                    add_child(window_mesh)
    for z in range(-40, 45, 16):
        for side in [-1, 1]:
            _box(self, "LampPost", Vector3(side * 8.3, 2.0, z), Vector3(0.12, 4.0, 0.12), Color(0.12,0.13,0.14))
            _box(self, "LampHead", Vector3(side * 8.0, 4.0, z), Vector3(0.8,0.16,0.3), Color(0.95,0.82,0.55))

func _make_player() -> void:
    var player := CharacterBody3D.new()
    player.name = "Player"
    player.position = Vector3(0, 0.3, 8)
    player.set_script(load("res://scripts/player_controller.gd"))
    var collider := CollisionShape3D.new()
    var capsule := CapsuleShape3D.new()
    capsule.radius = 0.42
    capsule.height = 1.8
    collider.shape = capsule
    collider.position.y = 0.9
    player.add_child(collider)
    var body := MeshInstance3D.new()
    var capsule_mesh := CapsuleMesh.new()
    capsule_mesh.radius = 0.42
    capsule_mesh.height = 1.8
    body.mesh = capsule_mesh
    var skin := StandardMaterial3D.new()
    skin.albedo_color = Color(0.12, 0.38, 0.82)
    skin.roughness = 0.72
    body.material_override = skin
    body.position.y = 0.9
    player.add_child(body)
    var head := MeshInstance3D.new()
    var head_mesh := SphereMesh.new()
    head_mesh.radius = 0.28
    head_mesh.height = 0.56
    head.mesh = head_mesh
    var skin_mat := StandardMaterial3D.new()
    skin_mat.albedo_color = Color(0.72, 0.52, 0.38)
    head.material_override = skin_mat
    head.position.y = 1.92
    player.add_child(head)
    var pivot := Node3D.new()
    pivot.name = "CameraPivot"
    pivot.position.y = 1.55
    player.add_child(pivot)
    var camera := Camera3D.new()
    camera.position = Vector3(0, 2.4, 6.5)
    camera.rotation_degrees.x = -12
    camera.current = true
    camera.fov = 72
    pivot.add_child(camera)
    add_child(player)

func _make_mobile_ui() -> void:
    var layer := CanvasLayer.new()
    layer.name = "MobileUI"
    add_child(layer)
    var joystick := Control.new()
    joystick.name = "VirtualJoystick"
    joystick.set_script(load("res://scripts/virtual_joystick.gd"))
    joystick.anchor_left = 0.04
    joystick.anchor_top = 0.68
    joystick.anchor_right = 0.04
    joystick.anchor_bottom = 0.68
    joystick.offset_right = 150
    joystick.offset_bottom = 150
    layer.add_child(joystick)
    _make_action_button(layer, "JUMP", "jump", Vector2(1130, 565), Vector2(110, 72))
    _make_action_button(layer, "RUN", "run", Vector2(1005, 635), Vector2(100, 64))
    var hint := Label.new()
    hint.text = "MOVE  •  DRAG RIGHT SIDE TO LOOK"
    hint.position = Vector2(18, 16)
    hint.add_theme_font_size_override("font_size", 18)
    hint.add_theme_color_override("font_color", Color.WHITE)
    layer.add_child(hint)

func _make_action_button(layer: CanvasLayer, caption: String, action: String, pos: Vector2, button_size: Vector2) -> void:
    var button := Button.new()
    button.text = caption
    button.position = pos
    button.size = button_size
    button.add_theme_font_size_override("font_size", 20)
    button.add_theme_color_override("font_color", Color.WHITE)
    button.add_theme_color_override("font_hover_color", Color.WHITE)
    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.08, 0.13, 0.22, 0.82)
    style.border_color = Color(0.78, 0.86, 1.0, 0.9)
    style.set_border_width_all(2)
    style.set_corner_radius_all(18)
    button.add_theme_stylebox_override("normal", style)
    button.add_theme_stylebox_override("hover", style)
    button.add_theme_stylebox_override("pressed", style)
    button.button_down.connect(func(): Input.action_press(action))
    button.button_up.connect(func(): Input.action_release(action))
    layer.add_child(button)
