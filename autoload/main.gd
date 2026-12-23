extends Node

const FADE_TIME := 0.35

var fade_layer: CanvasLayer
var fade_rect: ColorRect
var busy := false

func _ready() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS
    fade_layer = CanvasLayer.new()
    fade_layer.layer = 100
    add_child(fade_layer)
    
    fade_rect = ColorRect.new()
    fade_rect.color = Color.BLACK
    fade_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
    fade_rect.modulate.a = 0.0
    fade_layer.add_child(fade_rect)

func change_scene(path: String) -> void:
    if busy: return
    busy = true
    fade_rect.mouse_filter = Control.MOUSE_FILTER_STOP
    
    var tween := create_tween()
    tween.tween_property(fade_rect, "modulate:a", 1.0, FADE_TIME)
    await tween.finished
    
    get_tree().paused = false
    get_tree().change_scene_to_file(path)
    await get_tree().process_frame
    
    tween = create_tween()
    tween.tween_property(fade_rect, "modulate:a", 0.0, FADE_TIME)
    await tween.finished
    
    fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
    busy = false

func new_game() -> void:
    change_scene("res://scenes/game.tscn")

func to_title() -> void:
    change_scene("res://scenes/ui/title.tscn")
    
