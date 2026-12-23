extends Node2D

@onready var pause_menu: CanvasLayer = $Pause

func _ready() -> void:
    var version = ProjectSettings.get_setting_with_override("application/config/version")
    print("Build " + version)
    
    process_mode = Node.PROCESS_MODE_PAUSABLE

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_cancel"):
        pause_menu.toggle()
        get_viewport().set_input_as_handled()
