extends Control

# Display splash screen with fade.
# Any input skips.

@export var hold_time := 1.5
@export var fade_time := 0.6
@export var next_scene := "res://scenes/ui/title.tscn"

@onready var logo: TextureRect = $Logo

var finished := false

func _ready() -> void:
    logo.modulate.a = 0.0
    var tween := create_tween()
    tween.tween_property(logo, "modulate:a", 1.0, fade_time)
    tween.tween_interval(hold_time)
    tween.tween_property(logo, "modulate:a", 0.0, fade_time)
    tween.tween_callback(_go_next)

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventKey or event is InputEventMouseButton or event is InputEventJoypadButton:
        if event.is_pressed() and not event.is_echo():
            _go_next()
            
func _go_next() -> void:
    if finished: return
    finished = true
    Main.change_scene(next_scene)
