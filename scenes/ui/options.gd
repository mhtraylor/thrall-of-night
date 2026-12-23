extends Control

signal back_requested

@onready var master_vol_slider: HSlider = $Menu/MasterVolumeMenu/MasterSlider
@onready var music_vol_slider: HSlider = $Menu/MusicVolumeMenu/MusicSlider
@onready var sfx_vol_slider: HSlider = $Menu/SfxVolumeMenu/SfxSlider
@onready var back_btn: Button = $Menu/BackButton

func _ready() -> void:
    master_vol_slider.value = Settings.master_vol
    music_vol_slider.value  = Settings.music_vol
    sfx_vol_slider.value    = Settings.sfx_vol
    
    master_vol_slider.value_changed.connect(func(v): Settings.set_bus_vol("Master", v))
    music_vol_slider.value_changed.connect(func(v): Settings.set_bus_vol("Music", v))
    sfx_vol_slider.value_changed.connect(func(v): Settings.set_bus_vol("SFX", v))
    back_btn.pressed.connect(_on_back)
    back_btn.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_cancel"):
        _on_back()
        get_viewport().set_input_as_handled()

func _on_back() -> void:
    Settings.save_settings()
    back_requested.emit()
