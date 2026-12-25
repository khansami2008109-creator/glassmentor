extends Control

var finger := -1
var knob := Vector2.ZERO
var center := Vector2(75, 75)
var radius := 58.0

func _ready() -> void:
    mouse_filter = Control.MOUSE_FILTER_STOP
    custom_minimum_size = Vector2(150, 150)

func _draw() -> void:
    draw_circle(center, radius, Color(0.04, 0.06, 0.09, 0.42))
    draw_arc(center, radius, 0, TAU, 64, Color(0.85, 0.9, 1, 0.75), 3.0)
    draw_circle(center + knob, 25, Color(0.72, 0.82, 0.96, 0.72))

func _input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed and finger == -1 and get_global_rect().has_point(event.position):
            finger = event.index
            _move_stick(event.position)
        elif not event.pressed and event.index == finger:
            finger = -1
            knob = Vector2.ZERO
            _apply_actions(Vector2.ZERO)
            queue_redraw()
    elif event is InputEventScreenDrag and event.index == finger:
        _move_stick(event.position)

func _move_stick(global_pos: Vector2) -> void:
    var delta := global_pos - global_position - center
    knob = delta.limit_length(radius)
    _apply_actions(knob / radius)
    queue_redraw()

func _apply_actions(v: Vector2) -> void:
    _set_action("move_left", v.x < -0.25)
    _set_action("move_right", v.x > 0.25)
    _set_action("move_forward", v.y < -0.25)
    _set_action("move_back", v.y > 0.25)

func _set_action(action: String, pressed: bool) -> void:
    if pressed and not Input.is_action_pressed(action):
        Input.action_press(action)
    elif not pressed and Input.is_action_pressed(action):
        Input.action_release(action)
