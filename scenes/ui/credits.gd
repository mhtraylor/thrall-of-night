extends Control

# Scrolling credits. Any input skips.

@export var scroll_speed := 20.0
@export var title_scn    := "res://scenes/ui/title.tscn"

@onready var lines: VBoxContainer = $Viewport/Lines
@onready var viewport: Control    = $Viewport

var finished := false

func _ready() -> void:
    lines.position.y = viewport.size.y
    lines.position.x = (viewport.size.x - lines.size.x) * 0.5

func _process(delta: float) -> void:
    if finished: return
    lines.position.y -= scroll_speed * delta
    if lines.position.y + lines.size.y < 0.0:
        _finish()

func _unhandled_input(event: InputEvent) -> void:
    var valid_event_type := event is InputEventKey or event is InputEventMouseButton or event is InputEventJoypadButton
    var pressed := event.is_pressed() and not event.is_echo()
    if pressed and valid_event_type:
        _finish()

func _finish() -> void:
    if finished: return
    finished = true
    Main.change_scene(title_scn)
