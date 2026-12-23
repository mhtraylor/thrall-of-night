extends Control

@onready var newgame_btn: Button = $Menu/NewGameButton
@onready var options_btn: Button = $Menu/OptionsButton
@onready var credits_btn: Button = $Menu/CreditsButton

const OPTIONS_SCENE := preload("res://scenes/ui/options.tscn")
const CREDITS_SCENE := "res://scenes/ui/credits.tscn"

var options: Control = null

func _ready() -> void:
    newgame_btn.pressed.connect(_on_newgame_pressed)
    options_btn.pressed.connect(_on_options_pressed)
    credits_btn.pressed.connect(_on_credits_pressed)
    newgame_btn.grab_focus()

func _on_newgame_pressed() -> void:
    Main.new_game()

func _on_options_pressed() -> void:
    # We're showing options as overlay
    options = OPTIONS_SCENE.instantiate()
    add_child(options)
    options.back_requested.connect(_on_options_closed)
    _set_menu_enabled(false)

func _on_credits_pressed() -> void:
    Main.change_scene(CREDITS_SCENE)

func _on_options_closed() -> void:
    if is_instance_valid(options):
        options.queue_free()
    options = null
    _set_menu_enabled(true)
    options_btn.grab_focus()

func _set_menu_enabled(enabled: bool) -> void:
    $Menu.visible = enabled
