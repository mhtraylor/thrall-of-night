extends CanvasLayer

signal resumed

@onready var menu: VBoxContainer = $Menu
@onready var resume_btn: Button = $Menu/ResumeButton
@onready var options_btn: Button = $Menu/OptionsButton
@onready var quit_btn: Button = $Menu/QuitButton
@onready var options_host: Control = $OptionsHost

const OPTIONS_SCENE := preload("res://scenes/ui/options.tscn")
var options: Control = null

func _ready() -> void:
    process_mode = Node.PROCESS_MODE_WHEN_PAUSED
    visible = false
    options_host.visible = false
    options_host.mouse_filter = Control.MOUSE_FILTER_IGNORE
    resume_btn.pressed.connect(close)
    options_btn.pressed.connect(show_options)
    quit_btn.pressed.connect(quit)

func open() -> void:
    visible = true
    menu.visible = true
    resume_btn.grab_focus()
    get_tree().paused = true

func close() -> void:
    visible = false
    get_tree().paused = false
    resumed.emit()

func toggle() -> void:
    if visible: 
        close()
    else: 
        open()

func show_options() -> void:
    menu.visible = false
    options_host.visible = true
    options = OPTIONS_SCENE.instantiate()
    options_host.add_child(options)
    options.back_requested.connect(close_options)

func close_options() -> void:
    if is_instance_valid(options):
        options.queue_free()
    options = null
    options_host.visible = false
    menu.visible = true
    options_btn.grab_focus()

func quit() -> void:
    get_tree().paused = false
    Main.to_title()
