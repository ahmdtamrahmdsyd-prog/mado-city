extends Node

const SAVE_PATH := "user://prefs.cfg"

var prefs := {
	"character": "saif",
	"sound": true,
}

func get_pref(key: String):
	return prefs.get(key, null)

func set_pref(key: String, value) -> void:
	prefs[key] = value
	save_prefs()

func save_prefs() -> void:
	var cfg := ConfigFile.new()
	for k in prefs.keys():
		cfg.set_value("prefs", k, prefs[k])
	cfg.save(SAVE_PATH)

func load_prefs() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	for k in prefs.keys():
		if cfg.has_section_key("prefs", k):
			prefs[k] = cfg.get_value("prefs", k)
