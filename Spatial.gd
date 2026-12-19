func build_all_ui():
	ui = CanvasLayer.new(); add_child(ui)
	scope = Control.new(); scope.anchor_right = 1; scope.anchor_bottom = 1; scope.visible = false; ui.add_child(scope)
	var sh = ColorRect.new(); sh.anchor_top = 0.5; sh.anchor_bottom = 0.5; sh.anchor_right = 1; sh.margin_top = -1; sh.margin_bottom = 1; sh.color = Color.black; scope.add_child(sh)
	var sv = ColorRect.new(); sv.anchor_left = 0.5; sv.anchor_right = 0.5; sv.anchor_bottom = 1; sv.margin_left = -1; sv.margin_right = 1; sv.color = Color.black; scope.add_child(sv)
	hud = Control.new(); hud.anchor_right = 1; hud.anchor_bottom = 1; hud.visible = false; ui.add_child(hud)
	var cr = ColorRect.new(); cr.anchor_left = 0.5; cr.anchor_right = 0.5; cr.anchor_top = 0.5; cr.anchor_bottom = 0.5; cr.margin_left = -2; cr.margin_right = 2; cr.margin_top = -2; cr.margin_bottom = 2; cr.color = Color(0.1,1,0.2); hud.add_child(cr)
	radar_box = rect(hud, Vector2(18,18), Vector2(126,126), Color(0.06,0.09,0.13,0.85))
	rect(radar_box, Vector2(0,62), Vector2(126,2), Color(0.2,0.28,0.38,0.5)); rect(radar_box, Vector2(62,0), Vector2(2,126), Color(0.2,0.28,0.38,0.5)); rect(radar_box, Vector2(60,60), Vector2(6,6), Color(0.2,1,0.35))
	for _i in range(6): radar_dots.append(rect(radar_box, Vector2(60,60), Vector2(5,5), Color.red))
	kf_box = VBoxContainer.new(); kf_box.anchor_left = 1; kf_box.anchor_right = 1; kf_box.margin_left = -310; kf_box.margin_right = -18; kf_box.margin_top = 18; hud.add_child(kf_box)
	var hp_p = rect(hud, Vector2(18,-62), Vector2(165,42), Color(0.07,0.09,0.13,0.85)); hp_p.anchor_top = 1; hp_p.anchor_bottom = 1
	hp_lbl = lbl_ret(hp_p, "+ 100", Vector2(14,13), Color(0.2,0.92,0.42)); ar_lbl = lbl_ret(hp_p, "ARM 100", Vector2(88,13), Color(0.35,0.72,0.98))
	var r_hud = Control.new(); r_hud.anchor_left = 1; r_hud.anchor_right = 1; r_hud.anchor_top = 1; r_hud.anchor_bottom = 1; hud.add_child(r_hud)
	for i in range(3):
		var s = rect(r_hud, Vector2(-135,-205 + i*56), Vector2(115,48), Color(0.08,0.1,0.14,0.8)); lbl(s, str(i+1), Vector2(8,15), Color.white); slots.append(s)
		var ic = Polygon2D.new(); ic.position = Vector2(30,14); s.add_child(ic); slot_icons.append(ic)
	slot_icons[0].polygon = PoolVector2Array([Vector2(0,12), Vector2(22,10), Vector2(26,6), Vector2(48,6), Vector2(52,9), Vector2(72,9), Vector2(72,12), Vector2(44,12), Vector2(46,20), Vector2(38,20), Vector2(35,13), Vector2(0,16)])
	slot_icons[1].polygon = PoolVector2Array([Vector2(18,6), Vector2(56,6), Vector2(56,12), Vector2(34,12), Vector2(30,22), Vector2(20,22), Vector2(24,12), Vector2(18,12)])
	slot_icons[2].polygon = PoolVector2Array([Vector2(18,14), Vector2(34,12), Vector2(56,8), Vector2(52,15), Vector2(34,16), Vector2(18,18)])
	touch_ui = Control.new(); touch_ui.anchor_right = 1; touch_ui.anchor_bottom = 1; touch_ui.visible = touch_enabled; hud.add_child(touch_ui)
	var t_bl = Control.new(); t_bl.anchor_top = 1; t_bl.anchor_bottom = 1; touch_ui.add_child(t_bl)
	btn(t_bl, "W", Vector2(75,-210), Vector2(55,55), Color(1,1,1,0.22), "t_dir", [Vector2(0,-1)]); btn(t_bl, "S", Vector2(75,-100), Vector2(55,55), Color(1,1,1,0.22), "t_dir", [Vector2(0,1)])
	btn(t_bl, "A", Vector2(18,-155), Vector2(55,55), Color(1,1,1,0.22), "t_dir", [Vector2(-1,0)]); btn(t_bl, "D", Vector2(132,-155), Vector2(55,55), Color(1,1,1,0.22), "t_dir", [Vector2(1,0)])
	btn(t_bl, "STOP", Vector2(75,-155), Vector2(55,55), Color(1,0.3,0.3,0.28), "t_dir", [Vector2.ZERO])
	var t_br = Control.new(); t_br.anchor_left = 1; t_br.anchor_right = 1; t_br.anchor_top = 1; t_br.anchor_bottom = 1; touch_ui.add_child(t_br)
	btn(t_br, "FIRE", Vector2(-235,-145), Vector2(82,82), Color(0.92,0.22,0.22,0.55), "t_fire", []); btn(t_br, "SCOPE", Vector2(-235,-220), Vector2(82,55), Color(0.2,0.5,0.9,0.45), "t_scope", [])
	btn(t_br, "JUMP", Vector2(-140,-270), Vector2(75,52), Color(1,1,1,0.25), "t_jump", []); btn(t_br, "SHOP", Vector2(-140,-330), Vector2(75,48), Color(0.9,0.7,0.15,0.45), "t_shop", [])
	build_menus()
	func build_menus():
	buy = rect(ui, Vector2(-320,-210), Vector2(640,420), Color(0.07,0.09,0.13,0.96)); buy.anchor_left = 0.5; buy.anchor_right = 0.5; buy.anchor_top = 0.5; buy.anchor_bottom = 0.5; buy.visible = false
	for b_it in [[Vector2(20,20), Vector2(115,75), "DESERT\nEAGLE", "DEAGLE"], [Vector2(20,200), Vector2(115,85), "P250", "P250"], [Vector2(165,315), Vector2(145,65), "P90", "P90"], [Vector2(340,20), Vector2(165,65), "AK-47", "AK47"], [Vector2(340,315), Vector2(165,65), "AWP", "AWP"], [Vector2(530,316), Vector2(85,62), "KNIFE", "KNIFE"]]:
		btn(buy, b_it[2], b_it[0], b_it[1], Color(0.16,0.34,0.56), "buy_gun", [b_it[3]])
	menu = Control.new(); menu.anchor_right = 1; menu.anchor_bottom = 1; ui.add_child(menu)
	var prof = rect(menu, Vector2(24,24), Vector2(355,130), Color(0.08,0.1,0.14,0.9)); rect(prof, Vector2(14,14), Vector2(54,54), Color(0.85,0.9,0.95))
	lbl(prof, acc_name + (" [ADMIN]" if is_admin() else ""), Vector2(82,16), Color.white); lbl(prof, "ID: " + acc_id, Vector2(82,38), Color(0.65,0.78,0.92))
	coin_lbl = lbl_ret(prof, "COINS: " + str(coins), Vector2(82,58), Color(0.95,0.8,0.2))
	lbl(rect(prof, Vector2(14,84), Vector2(195,30), Color(0.14,0.18,0.25)), "MEDALS", Vector2(65,8), Color(0.85,0.9,1))
	lbl(rect(prof, Vector2(220,84), Vector2(118,30), Color(0.14,0.18,0.25)), "RANK", Vector2(38,8), Color(0.95,0.78,0.2))
	var b_left = Control.new(); b_left.anchor_top = 1; b_left.anchor_bottom = 1; menu.add_child(b_left)
	btn(b_left, "CMD", Vector2(24,-264), Vector2(74,74), Color(0.22,0.14,0.14,0.9), "toggle_console", []); btn(b_left, "ACC", Vector2(24,-180), Vector2(74,74), Color(0.1,0.13,0.18,0.9), "open_auth", [])
	btn(b_left, "★", Vector2(24,-96), Vector2(74,74), Color(0.1,0.13,0.18,0.9), "show_panel", ["set"])
	var r_bar = rect(menu, Vector2(-104,0), Vector2(104,515), Color(0.07,0.09,0.13,0.92)); r_bar.anchor_left = 1; r_bar.anchor_right = 1
	btn(r_bar, "▶", Vector2(18,85), Vector2(68,68), Color(0.14,0.82,0.32), "open_setup", []); btn(r_bar, "GUNS", Vector2(18,168), Vector2(68,62), Color(0.14,0.18,0.25), "show_panel", ["inv"])
	btn(r_bar, "CASE", Vector2(18,244), Vector2(68,62), Color(0.28,0.2,0.12), "show_panel", ["case"]); btn(r_bar, "USER", Vector2(18,320), Vector2(68,62), Color(0.14,0.18,0.25), "show_panel", ["fr"])
	btn(r_bar, "MICO", Vector2(18,396), Vector2(68,62), Color(0.14,0.18,0.25), "show_panel", ["info"])
	var bot_p = rect(menu, Vector2(-240,-245), Vector2(480,225), Color(0.08,0.1,0.14,0.95)); bot_p.anchor_left = 0.5; bot_p.anchor_right = 0.5; bot_p.anchor_top = 1; bot_p.anchor_bottom = 1; bot_p.name = "BotPanel"; bot_p.visible = false
	setup_ui = rect(ui, Vector2(-280,-195), Vector2(560,390), Color(0.07,0.09,0.13,0.97)); setup_ui.anchor_left = 0.5; setup_ui.anchor_right = 0.5; setup_ui.anchor_top = 0.5; setup_ui.anchor_bottom = 0.5; setup_ui.visible = false
	lbl(setup_ui, "CHOOSE MAP & TEAM", Vector2(195,18), Color.white); btn(setup_ui, "X", Vector2(515,10), Vector2(34,30), Color(0.7,0.18,0.2), "close_setup", [])
	btn(setup_ui, "SANDSTONE (DUST 2)", Vector2(30,75), Vector2(240,55), Color(0.18,0.34,0.54), "pick_map", ["DUST2"]); btn(setup_ui, "CHRISTMAS ITALY", Vector2(290,75), Vector2(240,55), Color(0.18,0.34,0.54), "pick_map", ["ITALY"])
	btn(setup_ui, "TEAM DEATHMATCH", Vector2(30,155), Vector2(240,50), Color(0.16,0.24,0.36), "pick_mode", ["TDM"]); btn(setup_ui, "AIM TRAINING", Vector2(290,155), Vector2(240,50), Color(0.16,0.24,0.36), "pick_mode", ["AIM"])
	btn(setup_ui, "SPECIAL FORCES (CT)", Vector2(30,245), Vector2(240,75), Color(0.14,0.42,0.85), "join_team", ["CT"]); btn(setup_ui, "TERRORISTS (T)", Vector2(290,245), Vector2(240,75), Color(0.85,0.32,0.16), "join_team", ["T"])
	auth_ui = rect(ui, Vector2(-230,-200), Vector2(460,400), Color(0.07,0.09,0.13,0.98)); auth_ui.anchor_left = 0.5; auth_ui.anchor_right = 0.5; auth_ui.anchor_top = 0.5; auth_ui.anchor_bottom = 0.5; auth_ui.visible = false
	lbl(auth_ui, "ACCOUNT & EMAIL VERIFY", Vector2(135,16), Color.white); btn(auth_ui, "X", Vector2(415,10), Vector2(34,28), Color(0.7,0.18,0.2), "close_auth", [])
	for fd in [["NickIn",55,"Nickname (CREATOR = ID 000001)",false], ["PassIn",102,"Password",true], ["MailIn",149,"Email for verify code",false], ["CodeIn",255,"6-digit code",false]]:
		var le = LineEdit.new(); le.name = fd[0]; le.rect_position = Vector2(40,fd[1]); le.rect_size = Vector2(240 if fd[0]=="CodeIn" else 380, 36); le.secret = fd[3]; le.placeholder_text = fd[2]; auth_ui.add_child(le)
	btn(auth_ui, "SEND EMAIL CODE", Vector2(40,198), Vector2(182,40), Color(0.18,0.45,0.78), "send_verify_code", []); btn(auth_ui, "LOGIN / RESET", Vector2(238,198), Vector2(182,40), Color(0.22,0.28,0.38), "direct_login", [])
	btn(auth_ui, "CONFIRM", Vector2(295,255), Vector2(125,36), Color(0.14,0.74,0.36), "confirm_code", [])
	var st_l = Label.new(); st_l.name = "AuthStat"; st_l.rect_position = Vector2(40,308); st_l.rect_size = Vector2(380,75); st_l.autowrap = true; st_l.add_color_override("font_color", Color(0.95,0.82,0.25)); auth_ui.add_child(st_l)
	con_ui = rect(ui, Vector2(0,0), Vector2(1920,290), Color(0.04,0.06,0.09,0.94)); con_ui.anchor_right = 1; con_ui.visible = false
	con_log = RichTextLabel.new(); con_log.rect_position = Vector2(16,12); con_log.rect_size = Vector2(980,225); con_log.scroll_following = true; con_ui.add_child(con_log)
	con_in = LineEdit.new(); con_in.rect_position = Vector2(16,245); con_in.rect_size = Vector2(840,34); con_in.placeholder_text = "Command ('help')..."; con_in.connect("text_entered", self, "run_console_cmd"); con_ui.add_child(con_in)
	btn(con_ui, "RUN", Vector2(870,245), Vector2(70,34), Color(0.16,0.65,0.35), "run_con_btn", []); btn(con_ui, "X", Vector2(950,245), Vector2(45,34), Color(0.7,0.2,0.2), "toggle_console", [])