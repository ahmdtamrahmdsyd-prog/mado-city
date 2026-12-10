class_name Ui
extends RefCounted

const GOLD := Color("#F2C14E")
const GOLD_SOFT := Color("#F7D98A")
const INK := Color("#06120C")
const PANEL := Color(0.04, 0.11, 0.08, 0.88)
const PANEL_LIGHT := Color(0.08, 0.19, 0.13, 0.94)
const WHITE := Color("#F4F7F5")
const MUTED := Color("#9BB3A6")
const GREEN := Color("#19A45C")

static func font_r() -> Font:
	return load("res://Almarai-Regular.ttf")

static func font_b() -> Font:
	return load("res://Almarai-Bold.ttf")

static func sb(color: Color, radius: int = 10, border: int = 0, border_color: Color = Color(0, 0, 0, 0)) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = color
	s.set_corner_radius_all(radius)
	s.set_border_width_all(border)
	s.border_color = border_color
	s.set_content_margin_all(4)
	return s

static func label(text: String, size: int, color: Color = WHITE, bold: bool = false) -> Label:
	var l := Label.new()
	l.text = text
	var f: Font = font_b() if bold else font_r()
	l.add_theme_font_override("font", f)
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	l.custom_minimum_size.y = ceil(f.get_height(size)) + 3.0
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l

static func button(text: String, size: int = 18, accent: Color = GOLD, dark_text: bool = true) -> Button:
	var b := Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_override("font", font_b())
	b.add_theme_font_size_override("font_size", size)
	var txt := INK if dark_text else WHITE
	for k in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		b.add_theme_color_override(k, txt)
	b.add_theme_stylebox_override("normal", sb(accent, 10))
	b.add_theme_stylebox_override("hover", sb(accent.lightened(0.16), 10))
	b.add_theme_stylebox_override("pressed", sb(accent.darkened(0.18), 10))
	b.add_theme_stylebox_override("focus", sb(Color(0, 0, 0, 0), 10))
	return b

static func ghost_button(text: String, size: int = 16) -> Button:
	var b := Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_override("font", font_b())
	b.add_theme_font_size_override("font_size", size)
	b.add_theme_color_override("font_color", WHITE)
	b.add_theme_color_override("font_hover_color", GOLD)
	b.add_theme_color_override("font_pressed_color", GOLD)
	b.add_theme_stylebox_override("normal", sb(Color(1, 1, 1, 0.07), 10, 1, Color(1, 1, 1, 0.16)))
	b.add_theme_stylebox_override("hover", sb(Color(1, 1, 1, 0.13), 10, 1, GOLD))
	b.add_theme_stylebox_override("pressed", sb(Color(1, 1, 1, 0.2), 10, 1, GOLD))
	b.add_theme_stylebox_override("focus", sb(Color(0, 0, 0, 0), 10))
	return b

static func card_button(w: float, h: float, selected: bool = false) -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(w, h)
	b.focus_mode = Control.FOCUS_NONE
	var border_color := GOLD if selected else Color(1, 1, 1, 0.12)
	var bg := PANEL_LIGHT if selected else PANEL
	b.add_theme_stylebox_override("normal", sb(bg, 12, 2 if selected else 1, border_color))
	b.add_theme_stylebox_override("hover", sb(PANEL_LIGHT, 12, 2, GOLD))
	b.add_theme_stylebox_override("pressed", sb(PANEL_LIGHT, 12, 2, GOLD))
	b.add_theme_stylebox_override("focus", sb(Color(0, 0, 0, 0), 12))
	return b

static func background(path: String) -> TextureRect:
	var t := TextureRect.new()
	t.texture = load(path)
	t.set_anchors_preset(Control.PRESET_FULL_RECT)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return t

static func overlay(alpha: float = 0.5) -> ColorRect:
	var c := ColorRect.new()
	c.color = Color(0.02, 0.05, 0.04, alpha)
	c.set_anchors_preset(Control.PRESET_FULL_RECT)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return c

static func content_box(margin_h: float, margin_v: float) -> VBoxContainer:
	var m := MarginContainer.new()
	m.set_anchors_preset(Control.PRESET_FULL_RECT)
	m.add_theme_constant_override("margin_left", int(margin_h))
	m.add_theme_constant_override("margin_right", int(margin_h))
	m.add_theme_constant_override("margin_top", int(margin_v))
	m.add_theme_constant_override("margin_bottom", int(margin_v))
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var v := VBoxContainer.new()
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	m.add_child(v)
	v.set_meta("margin", m)
	return v

static func place(c: Control, preset: int, l: float, t: float, r: float, b: float) -> void:
	c.set_anchors_and_offsets_preset(preset, Control.PRESET_MODE_KEEP_SIZE)
	c.offset_left = l
	c.offset_top = t
	c.offset_right = r
	c.offset_bottom = b

static func stat_bar(value: int, color: Color, width: float = 96.0) -> Control:
	var root := Control.new()
	root.custom_minimum_size = Vector2(width, 7)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var bg := ColorRect.new()
	bg.color = Color(1, 1, 1, 0.14)
	bg.size = Vector2(width, 7)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(bg)
	var fill := ColorRect.new()
	fill.color = color
	fill.size = Vector2(width * clampf(float(value) / 100.0, 0.06, 1.0), 7)
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(fill)
	return root

static func avatar(size: float, color: Color, letter: String) -> Control:
	var p := Panel.new()
	p.custom_minimum_size = Vector2(size, size)
	p.size = Vector2(size, size)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var s := StyleBoxFlat.new()
	s.bg_color = color
	s.set_corner_radius_all(int(size / 2.0))
	p.add_theme_stylebox_override("panel", s)
	var l := label(letter, int(size * 0.42), INK, true)
	l.set_anchors_preset(Control.PRESET_FULL_RECT)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	p.add_child(l)
	return p

static func outline(l: Label, px: int = 4) -> void:
	l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.65))
	l.add_theme_constant_override("outline_size", px)

static func hline(color: Color = Color(1, 1, 1, 0.12), h: float = 1.0) -> ColorRect:
	var c := ColorRect.new()
	c.color = color
	c.custom_minimum_size = Vector2(0, h)
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return c

static func top_bar(title: String, on_back: Callable) -> Control:
	var bar := Panel.new()
	bar.add_theme_stylebox_override("panel", sb(Color(0.02, 0.06, 0.04, 0.82), 0))
	place(bar, Control.PRESET_TOP_WIDE, 0, 0, 0, 44)
	bar.mouse_filter = Control.MOUSE_FILTER_PASS
	var back := ghost_button("رجوع ←", 13)
	back.custom_minimum_size = Vector2(84, 30)
	back.size = Vector2(84, 30)
	back.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	back.offset_left = -94
	back.offset_top = 7
	back.offset_right = -10
	back.offset_bottom = 37
	back.pressed.connect(on_back)
	bar.add_child(back)
	var l := label(title, 18, WHITE, true)
	l.set_anchors_preset(Control.PRESET_FULL_RECT)
	l.offset_right = -110
	l.offset_left = 110
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	bar.add_child(l)
	return bar

static func bottom_bar(height: float = 58.0) -> Control:
	var bar := Panel.new()
	bar.add_theme_stylebox_override("panel", sb(Color(0.02, 0.06, 0.04, 0.85), 0))
	place(bar, Control.PRESET_BOTTOM_WIDE, 0, -height, 0, 0)
	bar.mouse_filter = Control.MOUSE_FILTER_PASS
	return bar
