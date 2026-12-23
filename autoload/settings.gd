extends Node

const SETTINGS_PATH := "user/settings.cfg"

var master_vol: float = 1.0
var music_vol : float = 0.8
var sfx_vol   : float = 0.8

signal changed

func _ready() -> void:
    load_settings()
    apply_all()
    
func load_settings() -> void:
    var cfg := ConfigFile.new()
    if cfg.load(SETTINGS_PATH) != OK:
        return
    master_vol = cfg.get_value("audio", "master", master_vol)
    music_vol = cfg.get_value("audio", "music", music_vol)
    sfx_vol = cfg.get_value("audio", "sfx", sfx_vol)
    
func save_settings() -> void:
    var cfg := ConfigFile.new()
    cfg.set_value("audio", "master", master_vol)
    cfg.set_value("audio", "music", music_vol)
    cfg.set_value("audio", "sfx", sfx_vol)
    cfg.save(SETTINGS_PATH)
    
func apply_all() -> void:
    _apply_bus("Master", master_vol)
    _apply_bus("Music", music_vol)
    _apply_bus("SFX", sfx_vol)
    
func set_bus_vol(bus: String, linear: float) -> void:
    match bus:
        "Master": master_vol = linear
        "Music": music_vol = linear
        "SFX": sfx_vol = linear
    _apply_bus(bus, linear)
    
func _apply_bus(bus: String, linear: float) -> void:
    var i := AudioServer.get_bus_index(bus)
    if i == -1: return
    AudioServer.set_bus_volume_db(i, linear_to_db(maxf( linear, 0.0001)))
    AudioServer.set_bus_mute(i, linear <= 0.0)
    
