extends RefCounted


class CharacterSelect extends Control:
	var app
	var _start: Button

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		add_child(Ui.background("res://select_bg.png"))
		add_child(Ui.overlay(0.55))
		add_child(Ui.top_bar("اختار شخصيتك", func(): app.goto("title")))

		var center := CenterContainer.new()
		Ui.place(center, Control.PRESET_TOP_WIDE, 16, 52, -16, 300)
		center.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(center)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 8)
		center.add_child(row)
		for id in Data.CHARACTER_ORDER:
			row.add_child(_card(String(id)))

		var bar := Ui.bottom_bar(58)
		add_child(bar)
		_start = Ui.button("ابدأ اللعب", 19, Ui.GOLD)
		_start.custom_minimum_size = Vector2(240, 44)
		_start.size = Vector2(240, 44)
		_start.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
		_start.offset_left = 16
		_start.offset_top = -50
		_start.offset_right = 256
		_start.offset_bottom = -6
		_start.pressed.connect(func(): app.goto("loading"))
		bar.add_child(_start)

		var hint := Ui.label("", 13, Ui.WHITE, true)
		hint.name = "Hint"
		Ui.place(hint, Control.PRESET_BOTTOM_RIGHT, -520, -42, -16, -12)
		hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		bar.add_child(hint)
		_refresh_hint()

	func _refresh_hint() -> void:
		var ch := Data.character(String(State.get_pref("character")))
		var hint := find_child("Hint", true, false) as Label
		if hint != null:
			hint.text = "%s — %s" % [String(ch["name"]), String(ch["desc"])]

	func _card(id: String) -> Control:
		var c := Data.character(id)
		var selected := id == String(State.get_pref("character"))
		var b := Ui.card_button(118, 236, selected)
		b.pressed.connect(func(): _pick(id))

		var img := TextureRect.new()
		img.texture = load(String(c["portrait"]))
		img.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		img.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		img.mouse_filter = Control.MOUSE_FILTER_IGNORE
		img.set_anchors_preset(Control.PRESET_TOP_WIDE)
		img.offset_bottom = 156
		b.add_child(img)

		var tint := ColorRect.new()
		tint.color = Color(0.01, 0.03, 0.05, 0.25)
		tint.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tint.set_anchors_preset(Control.PRESET_TOP_WIDE)
		tint.offset_bottom = 156
		b.add_child(tint)

		var strip := ColorRect.new()
		strip.color = c["color"]
		strip.mouse_filter = Control.MOUSE_FILTER_IGNORE
		strip.set_anchors_preset(Control.PRESET_TOP_WIDE)
		strip.offset_bottom = 4
		b.add_child(strip)

		var v := VBoxContainer.new()
		v.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.set_anchors_preset(Control.PRESET_FULL_RECT)
		v.offset_left = 8
		v.offset_top = 162
		v.offset_right = -8
		v.offset_bottom = -8
		v.add_theme_constant_override("separation", 1)
		b.add_child(v)

		var nm := Ui.label(String(c["name"]), 17, Ui.WHITE, true)
		nm.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		v.add_child(nm)
		var tag := Ui.label(String(c["tag"]), 11, Ui.GOLD_SOFT)
		tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		v.add_child(tag)
		return b

	func _pick(id: String) -> void:
		State.set_pref("character", id)
		app.goto("select")
