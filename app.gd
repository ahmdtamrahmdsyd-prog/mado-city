extends Control

const SEL := preload("res://select.gd")
const CityScript := preload("res://city.gd")
const PlayScript := preload("res://play.gd")

var capture_mode := false
var _current: Control = null
var _world: Node3D = null

func _ready() -> void:
	State.load_prefs()
	layout_direction = Control.LAYOUT_DIRECTION_RTL
	capture_mode = OS.get_cmdline_user_args().has("--capture")
	if OS.get_cmdline_user_args().has("--pshot"):
		var city3 := CityScript.new()
		add_child(city3)
		var pl3 = PlayScript.new()
		add_child(pl3)
		pl3.setup(city3)
		pl3.cam_manual = true
		for i in 40:
			await get_tree().physics_frame
		pl3.player.global_position = Vector3(98.5, 0.06, 60.0)
		if pl3.player_anim != null and not OS.get_cmdline_user_args().has("--noanim"):
			var an := "Idle"
			if not pl3.player_anim.has_animation(an):
				var al: PackedStringArray = pl3.player_anim.get_animation_list()
				if al.size() > 0: an = String(al[0])
			pl3.player_anim.play(an)
			print("PSHOT playing=", an, " cur=", pl3.player_anim.current_animation, " model_visible=", pl3.player_model.visible)
		var cam3: Camera3D = pl3.cam
		cam3.fov = 55.0
		if pl3.player_anim != null and not OS.get_cmdline_user_args().has("--noanim"):
			pl3.player_anim.seek(1.2, true)
		for i in 10:
			await get_tree().process_frame
		cam3.position = Vector3(96.6, 1.42, 62.2)
		cam3.look_at(Vector3(98.5, 0.92, 60.0))
		for i in 4:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/player_close.png")
		print("SHOT player_close")
		var ro := cam3.project_ray_origin(Vector2(720, 150))
		var rd := cam3.project_ray_normal(Vector2(720, 150))
		var best: MeshInstance3D = null
		var bestd := 1e9
		var stk: Array = [city3]
		while stk.size() > 0:
			var n = stk.pop_back()
			if n is MeshInstance3D and (n as MeshInstance3D).mesh != null:
				var mi2 := n as MeshInstance3D
				var bb2: AABB = mi2.global_transform * mi2.get_aabb()
				if bb2.intersects_ray(ro, rd):
					var dd: float = (bb2.get_center() - ro).length()
					if dd < bestd:
						bestd = dd
						best = mi2
			for c in n.get_children():
				stk.push_back(c)
		if best != null:
			print("PICK name=", best.name, " parent=", best.get_parent().name, " dist=", snappedf(bestd, 0.1))
			for si in best.mesh.get_surface_count():
				var mm := best.get_active_material(si)
				if mm is StandardMaterial3D:
					var sm2 := mm as StandardMaterial3D
					print("PICK surf ", si, " rn=", sm2.resource_name, " albedo=", sm2.albedo_color, " tex=", sm2.albedo_texture, " rough=", sm2.roughness, " metal=", sm2.metallic, " emis=", sm2.emission_enabled, sm2.emission, " energy=", sm2.emission_energy_multiplier)
				else:
					print("PICK surf ", si, " mat=", mm)
		else:
			print("PICK nothing")
		cam3.fov = 62.0
		cam3.position = Vector3(98.5, 1.62, 63.4)
		cam3.look_at(Vector3(98.5, 1.15, 56.0))
		for i in 4:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/player_tp.png")
		print("SHOT player_tp")
		if pl3.player_anim != null and pl3.player_anim.has_animation("Walk"):
			pl3.player_anim.play("Walk")
			pl3.player_anim.seek(0.30, true)
			cam3.fov = 55.0
			cam3.position = Vector3(96.6, 1.42, 62.2)
			cam3.look_at(Vector3(98.5, 0.92, 60.0))
			for i in 8:
				await get_tree().process_frame
			await RenderingServer.frame_post_draw
			get_viewport().get_texture().get_image().save_png("/downloads/mado/player_walk.png")
			print("SHOT player_walk")
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--coastshot"):
		var c8 := CityScript.new()
		add_child(c8)
		for i in 20:
			await get_tree().physics_frame
		var cam8 := Camera3D.new()
		add_child(cam8)
		cam8.fov = 64.0
		cam8.far = 600.0
		cam8.position = Vector3(-360.0, 22.0, 1620.0)
		cam8.look_at(Vector3(-404.0, 2.0, 1000.0))
		cam8.current = true
		for i in 4:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/coast.png")
		print("SHOT coast")
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--fountainshot"):
		var c9 := CityScript.new()
		add_child(c9)
		for i in 20:
			await get_tree().physics_frame
		var cam9 := Camera3D.new()
		add_child(cam9)
		cam9.fov = 66.0
		cam9.far = 400.0
		cam9.position = Vector3(170.0, 12.0, 246.0)
		cam9.look_at(Vector3(170.0, 5.0, 320.0))
		cam9.current = true
		for i in 4:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/fountain.png")
		print("SHOT fountain")
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--beachshot"):
		var c7 := CityScript.new()
		add_child(c7)
		for i in 20:
			await get_tree().physics_frame
		var cam7 := Camera3D.new()
		add_child(cam7)
		cam7.fov = 64.0
		cam7.far = 2500.0
		cam7.position = Vector3(400.0, 24.0, 1706.0)
		cam7.look_at(Vector3(520.0, 0.0, 1900.0))
		cam7.current = true
		for i in 4:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/beach.png")
		print("SHOT beach")
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--airshot"):
		var c6 := CityScript.new()
		add_child(c6)
		for i in 20:
			await get_tree().physics_frame
		print("AIR t_built")
		var cam6 := Camera3D.new()
		add_child(cam6)
		cam6.fov = 62.0
		cam6.far = 420.0
		cam6.position = Vector3(430.0, 18.0, 1080.0)
		cam6.look_at(Vector3(452.0, 6.0, 1190.0))
		cam6.current = true
		for i in 4:
			await get_tree().process_frame
		print("AIR t_frames")
		await RenderingServer.frame_post_draw
		print("AIR t_drawn")
		get_viewport().get_texture().get_image().save_png("/downloads/mado/airport.png")
		print("SHOT airport")
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--desertshot"):
		var c5 := CityScript.new()
		add_child(c5)
		for i in 20:
			await get_tree().physics_frame
		var cam5 := Camera3D.new()
		add_child(cam5)
		cam5.fov = 62.0
		cam5.far = 2000.0
		cam5.position = Vector3(196.0, 5.2, 1082.0)
		cam5.look_at(Vector3(246.0, 5.0, 1216.0))
		cam5.current = true
		for i in 4:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/desert.png")
		print("SHOT desert")
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--oneshot"):
		var c3 := CityScript.new()
		add_child(c3)
		for i in 20:
			await get_tree().physics_frame
		var cam3 := Camera3D.new()
		add_child(cam3)
		cam3.fov = 62.0
		cam3.far = 1500.0
		cam3.position = Vector3(442.0, 52.0, 438.0)
		cam3.look_at(Vector3(170.0, 58.0, 150.0))
		cam3.current = true
		for i in 4:
			await get_tree().process_frame
		var stk2: Array = [c3]
		var hits2: Array = []
		var px2 := Vector2(160, 470)
		while stk2.size() > 0:
			var n2 = stk2.pop_back()
			if n2 is MeshInstance3D and (n2 as MeshInstance3D).mesh != null:
				var mi3 := n2 as MeshInstance3D
				var bb2: AABB = mi3.global_transform * mi3.get_aabb()
				var mn2 := Vector2(1e9, 1e9)
				var mx2 := Vector2(-1e9, -1e9)
				var inside2 := true
				for k in 8:
					var corner2 := bb2.get_endpoint(k)
					if cam3.is_position_behind(corner2):
						inside2 = false
						break
					var sp2 := cam3.unproject_position(corner2)
					mn2 = Vector2(min(mn2.x, sp2.x), min(mn2.y, sp2.y))
					mx2 = Vector2(max(mx2.x, sp2.x), max(mx2.y, sp2.y))
				if inside2 and px2.x >= mn2.x and px2.x <= mx2.x and px2.y >= mn2.y and px2.y <= mx2.y:
					hits2.append([(bb2.get_center() - cam3.global_position).length(), mi3])
			for c in n2.get_children():
				stk2.push_back(c)
		hits2.sort_custom(func(a, b): return a[0] < b[0])
		print("PROBE hits=", hits2.size())
		for h in hits2.slice(0, 10):
			var mi4: MeshInstance3D = h[1]
			var mm4 = mi4.get_active_material(0)
			var d := "name=" + String(mi4.name) + " dist=" + str(snappedf(h[0], 0.1)) + " mat=" + str(mm4)
			if mm4 is StandardMaterial3D:
				d += " alb=" + str((mm4 as StandardMaterial3D).albedo_color) + " tex=" + str((mm4 as StandardMaterial3D).albedo_texture) + " emis=" + str((mm4 as StandardMaterial3D).emission_enabled)
			print("   ", d)
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/skyline.png")
		print("SHOT oneshot")
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--bshot"):
		await _bshot_flow()
		return
	if OS.get_cmdline_user_args().has("--diag"):
		await _diag_flow()
		return
	if OS.get_cmdline_user_args().has("--pcheck"):
		var city2 := CityScript.new()
		add_child(city2)
		var pl2 = PlayScript.new()
		add_child(pl2)
		pl2.setup(city2)
		for i in 30:
			await get_tree().physics_frame
		var pm2: Node3D = pl2.player_model
		print("PCHECK model=", pm2)
		if pm2 != null:
			var st4: Array = [pm2]
			while st4.size() > 0:
				var c4 = st4.pop_back()
				if c4 is MeshInstance3D:
					var mi4 := c4 as MeshInstance3D
					print("PCHECK mesh ", mi4.name, " vis=", mi4.is_visible_in_tree(), " gp=", mi4.global_position, " aabb=", mi4.get_aabb().size, " skin=", mi4.skin != null, " mat=", mi4.get_active_material(0))
				for ch4 in c4.get_children():
					st4.push_back(ch4)
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--aerial"):
		await _aerial_flow()
		return
	if OS.get_cmdline_user_args().has("--cars"):
		await _cars_flow()
		return
	if OS.get_cmdline_user_args().has("--netcheck"):
		var c4 := CityScript.new()
		add_child(c4)
		var t4 := 0
		while t4 < 900:
			await get_tree().process_frame
			t4 += 1
			if c4.world.get("version", 0) != 3:
				break
		print("NETCHECK waited_frames=", t4, " version=", c4.world.get("version", 0))
		print("NETCHECK dns=", IP.resolve_hostname("cdn.jsdelivr.net", IP.TYPE_IPV4))
		print("NETCHECK dns_example=", IP.resolve_hostname("example.com", IP.TYPE_IPV4))
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--audit"):
		var c2 := CityScript.new()
		add_child(c2)
		for i in 5:
			await get_tree().physics_frame
		if OS.get_cmdline_user_args().has("--mats"):
			c2.diag_materials()
		else:
			c2.audit_clusters(OS.get_cmdline_user_args().has("--fix"))
		get_tree().quit()
		return
	if OS.get_cmdline_user_args().has("--bridgetest"):
		await _bridge_test()
		return
	if OS.get_cmdline_user_args().has("--walktest"):
		await _walk_test()
		return
	if OS.get_cmdline_user_args().has("--city"):
		await _city_flow()
		return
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

func _city_flow() -> void:
	var dir := "/tmp/shots3"
	DirAccess.make_dir_recursive_absolute(dir)
	var city := CityScript.new()
	add_child(city)
	var cam := Camera3D.new()
	cam.fov = 62.0
	add_child(cam)
	cam.current = true
	if OS.get_cmdline_user_args().has("--dbg"):
		city.dbg_floats()
	var i := 0
	for v in city.views():
		cam.position = v[0]
		cam.look_at(v[1])
		await get_tree().create_timer(0.5).timeout
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("%s/city_%02d.png" % [dir, i])
		print("SHOT city ", i)
		i += 1
	get_tree().quit()


func _capture_flow() -> void:
	var dir := "/tmp/shots3"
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


func _radial_scrim(w: float, h: float, alpha: float) -> TextureRect:
	var g := Gradient.new()
	g.colors = PackedColorArray([Color(0, 0, 0, alpha), Color(0, 0, 0, alpha * 0.55), Color(0, 0, 0, 0.0)])
	g.offsets = PackedFloat32Array([0.0, 0.55, 1.0])
	var t := GradientTexture2D.new()
	t.gradient = g
	t.width = 256
	t.height = 256
	t.fill = GradientTexture2D.FILL_RADIAL
	t.fill_from = Vector2(0.5, 0.5)
	t.fill_to = Vector2(1.0, 0.5)
	var r := TextureRect.new()
	r.texture = t
	r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	r.stretch_mode = TextureRect.STRETCH_SCALE
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.set_anchors_preset(Control.PRESET_CENTER)
	r.offset_left = -w * 0.5
	r.offset_right = w * 0.5
	r.offset_top = -h * 0.5
	r.offset_bottom = h * 0.5
	return r

func _side_fade(w: float, from_left: bool) -> TextureRect:
	var g := Gradient.new()
	g.colors = PackedColorArray([Color(0.008, 0.02, 0.03, 0.96), Color(0.008, 0.02, 0.03, 0.82), Color(0.008, 0.02, 0.03, 0.0)])
	g.offsets = PackedFloat32Array([0.0, 0.62, 1.0])
	var t := GradientTexture2D.new()
	t.gradient = g
	t.width = 256
	t.height = 1
	t.fill_from = Vector2(0, 0)
	t.fill_to = Vector2(1, 0)
	var r := TextureRect.new()
	r.texture = t
	r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	r.stretch_mode = TextureRect.STRETCH_SCALE
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.set_anchors_preset(Control.PRESET_LEFT_WIDE)
	r.offset_left = 0
	r.offset_right = w
	if not from_left:
		r.flip_h = true
		r.set_anchors_preset(Control.PRESET_RIGHT_WIDE)
		r.offset_left = -w
		r.offset_right = 0
	return r


class Splash extends Control:
	var app

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		add_child(Ui.background("res://title_bg.png"))
		add_child(Ui.overlay(0.28))
		add_child(app._radial_scrim(760.0, 340.0, 0.72))
		var center := CenterContainer.new()
		center.set_anchors_preset(Control.PRESET_FULL_RECT)
		center.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(center)
		var box := VBoxContainer.new()
		box.alignment = BoxContainer.ALIGNMENT_CENTER
		box.add_theme_constant_override("separation", 2)
		center.add_child(box)
		var t1 := Ui.label("MADO", 64, Ui.GOLD, true)
		t1.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		Ui.outline(t1, 7)
		box.add_child(t1)
		var t2 := Ui.label("C I T Y", 21, Ui.WHITE, true)
		t2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		Ui.outline(t2, 5)
		box.add_child(t2)
		var rule := ColorRect.new()
		rule.color = Ui.GOLD
		rule.custom_minimum_size = Vector2(74, 2)
		rule.size = Vector2(74, 2)
		rule.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var rc := CenterContainer.new()
		rc.add_child(rule)
		box.add_child(rc)
		var t3 := Ui.label("عالم مفتوح — من تطوير محمد تامر", 12, Color(0.85, 0.9, 0.88, 0.95))
		t3.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		Ui.outline(t3, 4)
		box.add_child(t3)
		var foot := Ui.label("الإصدار 0.1.0", 10, Color(1, 1, 1, 0.42))
		foot.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		foot.offset_top = -26
		foot.offset_bottom = -8
		foot.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		add_child(foot)
		box.pivot_offset = Vector2.ZERO
		box.modulate.a = 0.0
		var tw := create_tween()
		tw.tween_property(box, "modulate:a", 1.0, 0.55)
		if app.capture_mode:
			return
		await get_tree().create_timer(1.6).timeout
		app.goto("loading")


class Title extends Control:
	var app

	func _ready() -> void:
		set_anchors_preset(Control.PRESET_FULL_RECT)
		add_child(Ui.background("res://title_bg.png"))
		add_child(Ui.overlay(0.4))
		var shade := ColorRect.new()
		shade.color = Color(0.01, 0.03, 0.05, 0.62)
		Ui.place(shade, Control.PRESET_RIGHT_WIDE, -372, 0, 0, 0)
		shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(shade)
		add_child(app._side_fade(140.0, true))

		var logo := VBoxContainer.new()
		logo.add_theme_constant_override("separation", -6)
		logo.mouse_filter = Control.MOUSE_FILTER_IGNORE
		Ui.place(logo, Control.PRESET_TOP_RIGHT, -360, 16, -22, 126)
		add_child(logo)
		var t1 := Ui.label("MADO", 54, Ui.GOLD, true)
		t1.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		Ui.outline(t1, 6)
		logo.add_child(t1)
		var t2 := Ui.label("C I T Y", 15, Ui.WHITE, true)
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


func _walk_test() -> void:
	var city := CityScript.new()
	add_child(city)
	var play = PlayScript.new()
	add_child(play)
	play.setup(city)
	for i in 60:
		await get_tree().physics_frame
	var cols: Array = []
	for b in city.get_node("Colliders").get_children():
		if b is StaticBody3D:
			var sh: BoxShape3D = (b.get_child(0) as CollisionShape3D).shape
			if String(b.name).contains("Building") and sh.size.y > 4.0 and sh.size.x > 5.0 and sh.size.z > 5.0:
				cols.append(b)
	print("WALLTEST candidates=", cols.size())
	var target: StaticBody3D = null
	for cand in cols:
		var cp: Vector3 = cand.global_position
		var csz: BoxShape3D = (cand.get_child(0) as CollisionShape3D).shape
		var test := Vector3(cp.x, 0.4, cp.z - csz.size.z * 0.5 - 3.0)
		var free := true
		for b2 in city.get_node("Colliders").get_children():
			if b2 is StaticBody3D:
				var p2: Vector3 = b2.global_position
				var s2: BoxShape3D = (b2.get_child(0) as CollisionShape3D).shape
				if s2.size.x > 100.0 or s2.size.y < 1.0:
					continue
				if abs(test.x - p2.x) < s2.size.x * 0.5 + 0.6 and abs(test.z - p2.z) < s2.size.z * 0.5 + 0.6 and abs(test.y - p2.y) < s2.size.y * 0.5 + 1.0:
					free = false
					break
		if free:
			target = cand
			break
	if target == null:
		print("WALLTEST no free spot")
		get_tree().quit()
		return
	var tp: Vector3 = target.global_position
	var tsz: BoxShape3D = (target.get_child(0) as CollisionShape3D).shape
	print("WALLTEST target pos=", tp, " size=", tsz.size)
	# stand 4 m from the -Z face and walk into it
	var face_z: float = tp.z - tsz.size.z * 0.5
	var start := Vector3(tp.x, 0.4, face_z - 4.0)
	play.player.global_position = start
	play.player.velocity = Vector3.ZERO
	for i in 30:
		await get_tree().physics_frame
	play.walk_dir = Vector3(0, 0, 1)
	var before: Vector3 = play.player.global_position
	for i in 180:
		await get_tree().physics_frame
	var after: Vector3 = play.player.global_position
	play.walk_dir = Vector3.ZERO
	var gap: float = face_z - after.z
	print("WALLTEST start=", before, " end=", after, " moved=", snappedf((after - before).length(), 0.01), " gap_to_wall=", snappedf(gap, 0.02))
	print("WALLTEST blocked=", gap > -0.35 and gap < 1.2)
	print("WALLTEST fell_out=", after.y < -1.0)
	# car drive test on the wide avenue
	var car: VehicleBody3D = play.car
	car.contact_monitor = true
	car.max_contacts_reported = 6
	car.global_position = Vector3(96.0, 1.2, 40.0)
	car.linear_velocity = Vector3.ZERO
	for i in 40:
		await get_tree().physics_frame
	var cs: Vector3 = car.global_position
	play.drive = true
	for i in 240:
		await get_tree().physics_frame
		if i % 30 == 0:
			var contacts := 0
			for w in play.car_wheels:
				if w is VehicleWheel3D and (w as VehicleWheel3D).is_in_contact():
					contacts += 1
			var cn: Array = []
			for cb in car.get_colliding_bodies():
				var cbs := ""
				if cb is StaticBody3D and cb.get_child_count() > 0 and cb.get_child(0) is CollisionShape3D:
					var sh2: BoxShape3D = (cb.get_child(0) as CollisionShape3D).shape
					cbs = " pos=" + str(cb.global_position) + " size=" + str(sh2.size)
				cn.append(String(cb.name) + cbs)
			print("CART t=", snappedf(i / 60.0, 0.01), " pos=", car.global_position, " spd=", snappedf(car.linear_velocity.length(), 0.01), " contact=", contacts, " bodies=", cn)
	var ce: Vector3 = car.global_position
	play.drive = false
	print("CAR moved=", snappedf((ce - cs).length(), 0.01), " y=", snappedf(ce.y, 0.01), " fell_out=", ce.y < -1.0)
	print("WALKTEST DONE")
	get_tree().quit()

func _bridge_test() -> void:
	var city := CityScript.new()
	add_child(city)
	var play = PlayScript.new()
	add_child(play)
	play.setup(city)
	for i in 40:
		await get_tree().physics_frame
	# walk onto the bridge
	play.player.global_position = Vector3(204.0, 0.6, 466.0)
	play.player.velocity = Vector3.ZERO
	for i in 30:
		await get_tree().physics_frame
	play.walk_dir = Vector3(0, 0, 1)
	var ws: Vector3 = play.player.global_position
	for i in 200:
		await get_tree().physics_frame
	play.walk_dir = Vector3.ZERO
	var we: Vector3 = play.player.global_position
	print("BRWALK start=", ws, " end=", we, " moved=", snappedf((we - ws).length(), 0.01), " y=", snappedf(we.y, 0.01))
	# drive across
	var car: VehicleBody3D = play.car
	car.global_position = Vector3(204.0, 1.2, 1040.0)
	car.sleeping = false
	car.linear_velocity = Vector3.ZERO
	car.angular_velocity = Vector3.ZERO
	for i in 40:
		await get_tree().physics_frame
	var cs: Vector3 = car.global_position
	play.drive = true
	car.can_sleep = false
	car.sleeping = false
	for i in 600:
		await get_tree().physics_frame
		if i % 60 == 0:
			print("BRCAR t=", snappedf(i / 60.0, 0.01), " pos=", car.global_position, " spd=", snappedf(car.linear_velocity.length(), 0.01))
	var ce: Vector3 = car.global_position
	play.drive = false
	print("BRCAR start=", cs, " end=", ce, " moved=", snappedf((ce - cs).length(), 0.01), " y=", snappedf(ce.y, 0.01), " fell_out=", ce.y < -3.0)
	print("BRIDGETEST DONE")
	get_tree().quit()


func _aerial_flow() -> void:
	var city := CityScript.new()
	add_child(city)
	var play = PlayScript.new()
	add_child(play)
	play.setup(city)
	play.cam_manual = true
	for i in 60:
		await get_tree().physics_frame
	var cam: Camera3D = play.cam
	cam.fov = 52.0
	cam.far = 1200.0
	var centre := Vector3(204.0, 0.0, 210.0)
	cam.position = centre + Vector3(-70.0, 130.0, 150.0)
	cam.look_at(centre)
	for i in 4:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("/downloads/mado/aerial_hi.png")
	print("SHOT aerial")
	cam.fov = 68.0
	cam.position = Vector3(96.0, 1.9, 8.0)
	cam.look_at(Vector3(96.0, 4.0, 120.0))
	for i in 4:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("/downloads/mado/avenue.png")
	print("SHOT avenue")
	cam.position = Vector3(150.0, 1.75, 200.0)
	cam.look_at(Vector3(210.0, 5.0, 240.0))
	for i in 4:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("/downloads/mado/street2.png")
	print("SHOT street2")
	get_tree().quit()

func _cars_flow() -> void:
	var city := CityScript.new()
	add_child(city)
	var play = PlayScript.new()
	add_child(play)
	play.setup(city)
	play.cam_manual = true
	for i in 90:
		await get_tree().physics_frame
	var cam: Camera3D = play.cam
	var car_pos: Vector3 = play.car.global_position
	cam.position = car_pos + Vector3(-6.5, 2.1, -7.0)
	cam.look_at(car_pos + Vector3(0, 0.7, 0))
	for i in 4:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("/downloads/mado/car_close.png")
	print("SHOT car_close")
	play.player.global_position = Vector3(98.5, 0.3, 60.0)
	for i in 40:
		await get_tree().physics_frame
	var pp: Vector3 = play.player.global_position
	var pm: Node3D = play.player_model
	print("PLAYER model=", pm, " children=", pm.get_child_count() if pm != null else -1)
	if pm != null:
		var st3: Array = [pm]
		while st3.size() > 0:
			var c3 = st3.pop_back()
			if c3 is MeshInstance3D:
				var mi3 := c3 as MeshInstance3D
				print("PLAYER mesh ", mi3.name, " visible=", mi3.is_visible_in_tree(), " gp=", mi3.global_position, " aabb=", mi3.get_aabb().size, " skin=", mi3.skin != null)
			for ch3 in c3.get_children():
				st3.push_back(ch3)
	cam.position = Vector3(95.0, 1.7, 63.8)
	cam.look_at(Vector3(98.5, 1.0, 60.0))
	for i in 4:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("/downloads/mado/player_car.png")
	print("SHOT player_car pp=", pp)
	get_tree().quit()


func _diag_flow() -> void:
	var city := CityScript.new()
	add_child(city)
	var pl = PlayScript.new()
	add_child(pl)
	pl.setup(city)
	pl.cam_manual = true
	for i in 40:
		await get_tree().physics_frame
	print("DIAG colliders near avenue point:")
	for b in city.get_node("Colliders").get_children():
		if b is StaticBody3D:
			var p2: Vector3 = (b as Node3D).global_position
			var sh: BoxShape3D = ((b as StaticBody3D).get_child(0) as CollisionShape3D).shape
			var lo := p2 - sh.size * 0.5
			var hi := p2 + sh.size * 0.5
			if 96.0 > lo.x - 1.0 and 96.0 < hi.x + 1.0 and 46.3 > lo.z - 1.0 and 46.3 < hi.z + 1.0 and sh.size.y > 0.3:
				print("  COLL pos=", p2, " size=", sh.size)
	var cam: Camera3D = pl.cam
	cam.fov = 55.0
	cam.position = Vector3(96.6, 1.42, 62.2)
	cam.look_at(Vector3(98.5, 0.92, 60.0))
	for i in 3:
		await get_tree().process_frame
	var pixs: Array = [Vector2(700, 100), Vector2(760, 60), Vector2(790, 210), Vector2(730, 250)]
	for px in pixs:
		var hits: Array = []
		var stk: Array = [city]
		while stk.size() > 0:
			var n = stk.pop_back()
			if n is MeshInstance3D and (n as MeshInstance3D).mesh != null:
				var mi := n as MeshInstance3D
				var bb: AABB = mi.global_transform * mi.get_aabb()
				var mn := Vector2(1e9, 1e9)
				var mx := Vector2(-1e9, -1e9)
				var inside := true
				for k in 8:
					var corner := bb.get_endpoint(k)
					if cam.is_position_behind(corner):
						inside = false
						break
					var sp := cam.unproject_position(corner)
					mn = Vector2(min(mn.x, sp.x), min(mn.y, sp.y))
					mx = Vector2(max(mx.x, sp.x), max(mx.y, sp.y))
				if inside and px.x >= mn.x and px.x <= mx.x and px.y >= mn.y and px.y <= mx.y:
					hits.append([(bb.get_center() - cam.global_position).length(), mi])
			for c in n.get_children():
				stk.push_back(c)
		hits.sort_custom(func(a, b): return a[0] < b[0])
		print("DIAG px=", px, " hits=", hits.size())
		for h in hits.slice(0, 3):
			var mi2: MeshInstance3D = h[1]
			var info := "name=" + String(mi2.name) + " dist=" + str(snappedf(h[0], 0.1)) + " size=" + str(mi2.get_aabb().size)
			var mm := mi2.get_active_material(0)
			if mm is StandardMaterial3D:
				var sm3 := mm as StandardMaterial3D
				info += " albedo=" + str(sm3.albedo_color) + " tex=" + str(sm3.albedo_texture) + " emis=" + str(sm3.emission_enabled) + " energy=" + str(sm3.emission_energy_multiplier)
			else:
				info += " mat=" + str(mm)
			print("   ", info)
	get_tree().quit()


func _bshot_flow() -> void:
	var city := CityScript.new()
	add_child(city)
	var pl = PlayScript.new()
	add_child(pl)
	pl.setup(city)
	pl.cam_manual = true
	for i in 20:
		await get_tree().physics_frame
	var cam: Camera3D = pl.cam
	cam.fov = 60.0
	cam.far = 1500.0
	var shots := [
		["bridge_approach", Vector3(204.0, 3.2, 470.0), Vector3(204.0, 22.0, 700.0), 62.0],
		["bridge_mid", Vector3(198.0, 2.2, 760.0), Vector3(208.0, 42.0, 900.0), 62.0],
		["bridge_air", Vector3(105.0, 88.0, 468.0), Vector3(204.0, 10.0, 800.0), 58.0],
		["skyline", Vector3(442.0, 52.0, 438.0), Vector3(170.0, 58.0, 150.0), 62.0],
	]
	for sh in shots:
		cam.fov = sh[3]
		cam.position = sh[1]
		cam.look_at(sh[2])
		for i in 3:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		get_viewport().get_texture().get_image().save_png("/downloads/mado/%s.png" % sh[0])
		print("SHOT ", sh[0])
	get_tree().quit()
