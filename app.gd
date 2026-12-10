extends Control

const SEL := preload("res://select.gd")

var capture_mode := false
var _current: Control = null
var _world: Node3D = null

func _ready() -> void:
	State.load_prefs()
	layout_direction = Control.LAYOUT_DIRECTION_RTL
	capture_mode = OS.get_cmdline_user_args().has("--capture")
	if capture_mode:
		await _capture_flow()
		return
	goto("splash")

func _make(screen: String) -> Control:
	match screen:
		"splash":
			return Splash.new()
		"title":
			return Title.new()
		"select":
			return SEL.CharacterSelect.new()
		"loading":
			return Loading.new()
	push_error("unknown screen: " + screen)
	return null

func _clear() -> void:
	if _current != null:
		_current.queue_free()
		_current = null
	if _world != null:
		_world.queue_free()
		_world = null

func goto(screen: String) -> void:
	var scr := _make(screen)
	if scr == null:
		return
	_clear()
	await get_tree().process_frame
	scr.app = self
	scr.name = screen
	add_child(scr)
	scr.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_KEEP_SIZE)
	scr.size = get_viewport_rect().size
	_current = scr
	scr.modulate.a = 0.0
	var tw := scr.create_tween()
	tw.tween_property(scr, "modulate:a", 1.0, 0.18)

func start_world() -> void:
	_clear()
	await get_tree().process_frame
	var w := World.new()
	w.app = self
	add_child(w)
	_world = w
	var hud := WorldHud.new()
	hud.app = self
	add_child(hud)
	_current = hud

func toast(text: String) -> void:
	var old := get_node_or_null("Toast")
	if old != null:
		old.queue_free()
	var p := Panel.new()
	p.name = "Toast"
	p.add_theme_stylebox_override("panel", Ui.sb(Color(0.02, 0.06, 0.04, 0.95), 10, 1, Ui.GOLD))
	p.custom_minimum_size = Vector2(380, 42)
	p.size = Vector2(380, 42)
	p.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	p.position = Vector2(-190, -74)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var l := Ui.label(text, 13, Ui.WHITE)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.set_anchors_preset(Control.PRESET_FULL_RECT)
	p.add_child(l)
	add_child(p)
	var tw := p.create_tween()
	tw.tween_interval(1.8)
	tw.tween_property(p, "modulate:a", 0.0, 0.35)
	tw.tween_callback(p.queue_free)

func _capture_flow() -> void:
	var dir := "/tmp/shots"
	DirAccess.make_dir_recursive_absolute(dir)
	var steps := [["splash", 1.5], ["title", 1.0], ["select", 1.0], ["loading", 1.0]]
	var i := 0
	for s in steps:
		goto(s[0])
		await get_tree().create_timer(s[1]).timeout
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s/%02d_%s.png" % [dir, i, s[0]])
		print("SHOT ", s[0])
		i += 1
	await start_world()
	await get_tree().create_timer(2.0).timeout
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%02d_world.png" % [dir, i])
	print("SHOT world")
	get_tree().quit()


class Splash extends Control:
	var app

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		add_child(Ui.background("res://title_bg.png"))
		add_child(Ui.overlay(0.35))
		var center := CenterContainer.new()
		center.set_anchors_preset(Control.PRESET_FULL_RECT)
		center.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(center)
		var box := VBoxContainer.new()
		box.alignment = BoxContainer.ALIGNMENT_CENTER
		box.add_theme_constant_override("separation", 4)
		center.add_child(box)
		var t1 := Ui.label("MADO", 60, Ui.GOLD, true)
		t1.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		Ui.outline(t1, 6)
		box.add_child(t1)
		var t2 := Ui.label("C I T Y", 20, Ui.WHITE, true)
		t2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		Ui.outline(t2, 5)
		box.add_child(t2)
		var t3 := Ui.label("عالم مفتوح — نسخة تجريبية", 13, Ui.MUTED)
		t3.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		Ui.outline(t3, 4)
		box.add_child(t3)
		if app.capture_mode:
			return
		await get_tree().create_timer(2.4).timeout
		app.goto("title")


class Title extends Control:
	var app

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		add_child(Ui.background("res://title_bg.png"))
		add_child(Ui.overlay(0.45))
		var shade := ColorRect.new()
		shade.color = Color(0.01, 0.03, 0.05, 0.6)
		Ui.place(shade, Control.PRESET_RIGHT_WIDE, -380, 0, 0, 0)
		shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(shade)

		var logo := VBoxContainer.new()
		logo.add_theme_constant_override("separation", -8)
		logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
		Ui.place(logo, Control.PRESET_TOP_RIGHT, -360, 12, -22, 122)
		add_child(logo)
		var t1 := Ui.label("MADO", 52, Ui.GOLD, true)
		t1.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		Ui.outline(t1, 6)
		logo.add_child(t1)
		var t2 := Ui.label("C I T Y", 16, Ui.WHITE, true)
		t2.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		Ui.outline(t2, 4)
		logo.add_child(t2)
		var t3 := Ui.label("عالم مفتوح", 12, Ui.MUTED)
		t3.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		logo.add_child(t3)

		var col := VBoxContainer.new()
		col.add_theme_constant_override("separation", 8)
		Ui.place(col, Control.PRESET_TOP_RIGHT, -320, 132, -22, 348)
		add_child(col)

		var play := Ui.button("العب", 26, Ui.GOLD)
		play.custom_minimum_size = Vector2(298, 58)
		play.pressed.connect(func(): app.goto("select"))
		col.add_child(play)

		var chars := Ui.ghost_button("الشخصيات", 15)
		chars.custom_minimum_size = Vector2(298, 40)
		chars.pressed.connect(func(): app.goto("select"))
		col.add_child(chars)

		var about := Ui.ghost_button("عن اللعبة", 15)
		about.custom_minimum_size = Vector2(298, 40)
		about.pressed.connect(func(): app.toast("MADO City — نسخة 0.1 — لسه في البداية، المدينة جاية بالتدريج"))
		col.add_child(about)

		var version := Ui.label("الإصدار 0.1.0", 11, Color(1, 1, 1, 0.5))
		Ui.place(version, Control.PRESET_BOTTOM_LEFT, 16, -26, 200, -8)
		add_child(version)


class Loading extends Control:
	var app
	var _bar: ProgressBar
	var _pct: Label

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		var bg := Ui.background("res://title_bg.png")
		bg.modulate = Color(0.6, 0.65, 0.7, 0.45)
		add_child(bg)
		add_child(Ui.overlay(0.6))
		var center := CenterContainer.new()
		center.set_anchors_preset(Control.PRESET_FULL_RECT)
		center.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(center)
		var box := VBoxContainer.new()
		box.custom_minimum_size = Vector2(420, 0)
		box.add_theme_constant_override("separation", 8)
		center.add_child(box)
		var ch := Data.character(String(State.get_pref("character")))
		var title := Ui.label("جاري تحميل المدينة", 22, Ui.GOLD, true)
		title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(title)
		var sub := Ui.label("الشخصية: %s — %s" % [String(ch["name"]), String(ch["tag"])], 13, Ui.WHITE)
		sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(sub)
		_bar = ProgressBar.new()
		_bar.max_value = 100.0
		_bar.value = 0.0
		_bar.show_percentage = false
		_bar.custom_minimum_size = Vector2(420, 12)
		_bar.add_theme_stylebox_override("background", Ui.sb(Color(1, 1, 1, 0.12), 6))
		_bar.add_theme_stylebox_override("fill", Ui.sb(Ui.GOLD, 6))
		box.add_child(_bar)
		_pct = Ui.label("0%", 12, Ui.WHITE, true)
		_pct.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(_pct)
		_run()

	func _run() -> void:
		var assets := ["res://title_bg.png", "res://select_bg.png", "res://char_1.png", "res://char_2.png", "res://char_3.png", "res://char_4.png", "res://char_5.png", "res://char_6.png"]
		for i in assets.size():
			ResourceLoader.load(assets[i])
			var v := float(i + 1) / float(assets.size()) * 100.0
			_bar.value = v
			_pct.text = "%d%%" % int(v)
			if not app.capture_mode:
				await get_tree().create_timer(0.12).timeout
		if app.capture_mode:
			return
		await get_tree().create_timer(0.3).timeout
		app.start_world()


class World extends Node3D:
	var app
	var _cam: Camera3D
	var _t := 0.0

	func _ready() -> void:
		var env := Environment.new()
		env.background_mode = Environment.BG_COLOR
		env.background_color = Color(0.02, 0.04, 0.07)
		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		env.ambient_light_color = Color(0.4, 0.48, 0.66)
		env.ambient_light_energy = 1.1
		env.fog_enabled = true
		env.fog_light_color = Color(0.07, 0.1, 0.17)
		env.fog_density = 0.018
		var we := WorldEnvironment.new()
		we.environment = env
		add_child(we)

		var sun := DirectionalLight3D.new()
		sun.rotation_degrees = Vector3(-52, -38, 0)
		sun.light_energy = 1.2
		sun.shadow_enabled = true
		add_child(sun)

		var ground := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = Vector2(240, 240)
		ground.mesh = pm
		ground.material_override = _mat(Color(0.09, 0.11, 0.13))
		add_child(ground)

		var road := MeshInstance3D.new()
		var rp := PlaneMesh.new()
		rp.size = Vector2(16, 240)
		road.mesh = rp
		road.position = Vector3(0, 0.02, 0)
		road.material_override = _mat(Color(0.045, 0.05, 0.06))
		add_child(road)

		for i in range(-12, 13):
			var dash := MeshInstance3D.new()
			var bm := BoxMesh.new()
			bm.size = Vector3(0.28, 0.02, 2.4)
			dash.mesh = bm
			dash.position = Vector3(0, 0.03, i * 6.0)
			dash.material_override = _emissive(Color(0.95, 0.85, 0.45), 0.8)
			add_child(dash)

		var rng := RandomNumberGenerator.new()
		rng.seed = 20261210
		for i in 16:
			var side := -1.0 if i % 2 == 0 else 1.0
			var h := rng.randf_range(7.0, 24.0)
			var w := rng.randf_range(6.0, 11.0)
			var d := rng.randf_range(8.0, 15.0)
			var b := MeshInstance3D.new()
			var bmesh := BoxMesh.new()
			bmesh.size = Vector3(w, h, d)
			b.mesh = bmesh
			var x := side * rng.randf_range(15.0, 28.0)
			var z := -70.0 + i * 9.0
			b.position = Vector3(x, h / 2.0, z)
			b.material_override = _mat(Color(0.08, 0.1, 0.13))
			add_child(b)
			var win := MeshInstance3D.new()
			var wm := BoxMesh.new()
			wm.size = Vector3(w * 0.62, h * 0.5, 0.25)
			win.mesh = wm
			win.position = Vector3(x, h * 0.45, z - signf(x) * (d / 2.0 + 0.14))
			win.material_override = _emissive(Color(0.95, 0.78, 0.4), 1.1)
			add_child(win)

		for i in range(-4, 5):
			_add_lamp(Vector3(-10.0, 0, i * 20.0))
			_add_lamp(Vector3(10.0, 0, i * 20.0 + 10.0))

		var ch := Data.character(String(State.get_pref("character")))
		var player := _build_character(ch["color"])
		player.position = Vector3(0, 0, 3)
		add_child(player)

		_cam = Camera3D.new()
		_cam.position = Vector3(7.5, 3.4, 11.0)
		add_child(_cam)
		_cam.look_at(Vector3(0, 1.4, 0))

	func _mat(c: Color) -> StandardMaterial3D:
		var m := StandardMaterial3D.new()
		m.albedo_color = c
		m.roughness = 0.9
		return m

	func _emissive(c: Color, energy: float) -> StandardMaterial3D:
		var m := StandardMaterial3D.new()
		m.albedo_color = c
		m.emission_enabled = true
		m.emission = c
		m.emission_energy_multiplier = energy
		return m

	func _add_lamp(pos: Vector3) -> void:
		var pole := MeshInstance3D.new()
		var pm := CylinderMesh.new()
		pm.top_radius = 0.09
		pm.bottom_radius = 0.11
		pm.height = 5.2
		pole.mesh = pm
		pole.position = pos + Vector3(0, 2.6, 0)
		pole.material_override = _mat(Color(0.15, 0.16, 0.18))
		add_child(pole)
		var head := MeshInstance3D.new()
		var hm := BoxMesh.new()
		hm.size = Vector3(0.7, 0.14, 0.3)
		head.mesh = hm
		head.position = pos + Vector3(0, 5.2, 0)
		head.material_override = _emissive(Color(1.0, 0.86, 0.55), 2.0)
		add_child(head)
		var light := OmniLight3D.new()
		light.position = pos + Vector3(0, 5.0, 0)
		light.light_color = Color(1.0, 0.88, 0.6)
		light.light_energy = 1.6
		light.omni_range = 12.0
		add_child(light)

	func _build_character(color: Color) -> Node3D:
		var root := Node3D.new()
		var body := MeshInstance3D.new()
		var cap := CapsuleMesh.new()
		cap.radius = 0.32
		cap.height = 1.15
		body.mesh = cap
		body.position = Vector3(0, 0.95, 0)
		body.material_override = _mat(color)
		root.add_child(body)
		var head := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = 0.21
		sm.height = 0.42
		head.mesh = sm
		head.position = Vector3(0, 1.72, 0)
		head.material_override = _mat(Color(0.86, 0.72, 0.6))
		root.add_child(head)
		for side in [-1.0, 1.0]:
			var leg := MeshInstance3D.new()
			var lm := CapsuleMesh.new()
			lm.radius = 0.13
			lm.height = 0.8
			leg.mesh = lm
			leg.position = Vector3(0.16 * side, 0.4, 0)
			leg.material_override = _mat(Color(0.12, 0.13, 0.16))
			root.add_child(leg)
		return root

	func _process(delta: float) -> void:
		_t += delta
		if _cam != null:
			var a := sin(_t * 0.25) * 0.5
			_cam.position = Vector3(7.5 * cos(a), 3.4, 11.0 * sin(a + 1.2))
			_cam.look_at(Vector3(0, 1.4, 0))


class WorldHud extends Control:
	var app

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		var ch := Data.character(String(State.get_pref("character")))

		var bar := Panel.new()
		bar.add_theme_stylebox_override("panel", Ui.sb(Color(0.02, 0.05, 0.07, 0.8), 0))
		Ui.place(bar, Control.PRESET_TOP_WIDE, 0, 0, 0, 44)
		bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(bar)

		var name_label := Ui.label("%s — %s" % [String(ch["name"]), String(ch["tag"])], 16, Ui.GOLD, true)
		Ui.place(name_label, Control.PRESET_TOP_RIGHT, -420, 6, -16, 38)
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		bar.add_child(name_label)

		var menu_btn := Ui.ghost_button("القائمة", 13)
		menu_btn.custom_minimum_size = Vector2(90, 30)
		menu_btn.size = Vector2(90, 30)
		menu_btn.set_anchors_preset(Control.PRESET_TOP_LEFT)
		menu_btn.offset_left = 12
		menu_btn.offset_top = 7
		menu_btn.offset_right = 102
		menu_btn.offset_bottom = 37
		menu_btn.mouse_filter = Control.MOUSE_FILTER_STOP
		menu_btn.pressed.connect(func(): app.goto("title"))
		bar.add_child(menu_btn)

		var note := Ui.label("العالم التجريبي — المدينة والسيارات والمهمات جاية في التحديثات الجاية", 12, Ui.MUTED)
		note.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		note.offset_top = -26
		note.offset_bottom = -6
		note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		add_child(note)
