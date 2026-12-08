extends AcceptDialog

## Diálogo de compartilhamento por QR (tudo 100% dentro do jogo, no padrão visual da bancada).
## No modo Exportar: exibe apenas o QR Code e o botão «Copiar Código».
## No modo Importar: abre a câmera nativamente dentro do jogo (se disponível) e possui o botão «Colar Código» (Ctrl+C).

const UI_BG_BOARD := Color(0.50, 0.17, 0.25, 0.99)
const UI_BG_RECESS := Color(0.22, 0.08, 0.12, 0.97)
const UI_BORDER_DARK := Color(0.12, 0.04, 0.06, 1.0)
const UI_BORDER_WARM := Color(0.84, 0.56, 0.34, 0.95)
const UI_TEXT_CREAM := Color(0.99, 0.94, 0.84, 1.0)
const UI_TEXT_LIGHT := Color(0.96, 0.95, 0.94, 1.0)

@onready var qr_frame: PanelContainer = get_node_or_null("%QrFrame")
@onready var qr_image: TextureRect = %QrImage
@onready var status_label: Label = %StatusLabel
@onready var payload_edit: TextEdit = %PayloadEdit
@onready var btn_paste: Button = get_node_or_null("%BtnPastePayload")
@onready var btn_copy: Button = %BtnCopyPayload
@onready var btn_import: Button = %BtnImportPayload

signal import_requested(csv_text: String)

var _payload: String = ""
var _mode: String = "export"
var _camera_active: bool = false
var _poll_accum: float = 0.0
var _active_feed: CameraFeed = null


func _ready() -> void:
	wrap_controls = false
	ok_button_text = "Fechar"
	_apply_game_theme()

	if btn_paste:
		btn_paste.icon = UiIcons.get_icon("paste")
		if not btn_paste.pressed.is_connected(_on_paste_pressed):
			btn_paste.pressed.connect(_on_paste_pressed)
	if btn_copy:
		btn_copy.icon = UiIcons.get_icon("copy")
		btn_copy.text = "Copiar Código"
		if not btn_copy.pressed.is_connected(_on_copy_pressed):
			btn_copy.pressed.connect(_on_copy_pressed)
	if btn_import:
		btn_import.icon = UiIcons.get_icon("play")
		if not btn_import.pressed.is_connected(_on_import_pressed):
			btn_import.pressed.connect(_on_import_pressed)
	if not visibility_changed.is_connected(_on_visibility_changed):
		visibility_changed.connect(_on_visibility_changed)
	set_process(false)


func _apply_game_theme() -> void:
	var panel_sb := StyleBoxFlat.new()
	panel_sb.bg_color = UI_BG_BOARD
	panel_sb.border_color = UI_BORDER_DARK
	panel_sb.set_border_width_all(3)
	panel_sb.set_corner_radius_all(2)
	panel_sb.anti_aliasing = true
	panel_sb.content_margin_left = 10
	panel_sb.content_margin_right = 10
	panel_sb.content_margin_top = 8
	panel_sb.content_margin_bottom = 10
	add_theme_stylebox_override("panel", panel_sb)
	add_theme_color_override("title_color", UI_TEXT_CREAM)

	if qr_frame:
		var qr_sb := StyleBoxFlat.new()
		qr_sb.bg_color = Color(0.98, 0.96, 0.92, 1.0)
		qr_sb.border_color = UI_BORDER_DARK
		qr_sb.set_border_width_all(3)
		qr_sb.set_corner_radius_all(2)
		qr_sb.anti_aliasing = true
		qr_sb.content_margin_left = 8
		qr_sb.content_margin_right = 8
		qr_sb.content_margin_top = 8
		qr_sb.content_margin_bottom = 8
		qr_frame.add_theme_stylebox_override("panel", qr_sb)

	if payload_edit:
		var ed_sb := StyleBoxFlat.new()
		ed_sb.bg_color = UI_BG_RECESS
		ed_sb.border_color = UI_BORDER_WARM
		ed_sb.set_border_width_all(2)
		ed_sb.set_corner_radius_all(2)
		ed_sb.anti_aliasing = true
		ed_sb.content_margin_left = 10
		ed_sb.content_margin_right = 10
		ed_sb.content_margin_top = 8
		ed_sb.content_margin_bottom = 8
		payload_edit.add_theme_stylebox_override("normal", ed_sb)
		payload_edit.add_theme_stylebox_override("focus", ed_sb)
		payload_edit.add_theme_color_override("font_color", UI_TEXT_LIGHT)
		payload_edit.add_theme_color_override("font_placeholder_color", Color(0.80, 0.72, 0.74, 0.75))
		payload_edit.scroll_fit_content_height = false
		payload_edit.scroll_fit_content_width = false
		payload_edit.clip_contents = true
		payload_edit.size_flags_vertical = Control.SIZE_FILL
		payload_edit.add_theme_font_size_override("font_size", 13)

	if status_label:
		_style_game_label(status_label, 14, UI_TEXT_LIGHT)

	PanelArtLoader.skin_all_buttons(self)
	var ok_btn := get_ok_button()
	if ok_btn:
		ok_btn.custom_minimum_size = Vector2(110, 36)
		PanelArtLoader.apply_button_style(ok_btn)
	for b in [btn_paste, btn_copy, btn_import, ok_btn]:
		if b:
			b.add_theme_font_size_override("font_size", 16)


func _style_game_label(lbl: Label, font_size: int, col: Color) -> void:
	lbl.add_theme_font_size_override("font_size", font_size)
	lbl.add_theme_color_override("font_color", col)
	lbl.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	lbl.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.85))
	lbl.add_theme_constant_override("outline_size", 3)
	lbl.add_theme_constant_override("shadow_offset_x", 1)
	lbl.add_theme_constant_override("shadow_offset_y", 1)


func setup_export(payload: String, texture: ImageTexture, _info: String = "") -> void:
	_stop_camera()
	_mode = "export"
	_payload = payload
	title = "QR da Sequência"
	min_size = Vector2i(380, 400)
	size = Vector2i(380, 400)
	if qr_frame:
		qr_frame.visible = true
	if qr_image:
		qr_image.custom_minimum_size = Vector2(190, 190)
		qr_image.texture = texture
		qr_image.visible = true
	if payload_edit:
		payload_edit.text = payload
		payload_edit.editable = false
		payload_edit.visible = false
	if status_label:
		status_label.text = "Escaneie o QR Code ou copie o código."
	if btn_paste:
		btn_paste.visible = false
	if btn_import:
		btn_import.visible = false
	if btn_copy:
		btn_copy.text = "Copiar Código"
		btn_copy.visible = true
	if OS.has_feature("web"):
		WebClipboardHelper.set_web_paste_listener_active(false)


func setup_import() -> void:
	_stop_camera()
	_mode = "import"
	_payload = ""
	title = "Importar via QR Code"
	min_size = Vector2i(520, 360)
	size = Vector2i(520, 370)
	if qr_frame:
		qr_frame.visible = false
	if qr_image:
		qr_image.custom_minimum_size = Vector2(200, 140)
		qr_image.texture = null
		qr_image.visible = false
	if payload_edit:
		payload_edit.visible = true
		payload_edit.text = ""
		payload_edit.editable = true
		payload_edit.scroll_fit_content_height = false
		payload_edit.scroll_fit_content_width = false
		payload_edit.size_flags_vertical = Control.SIZE_FILL
		payload_edit.custom_minimum_size = Vector2(0, 110)
		payload_edit.size.y = 110.0
		payload_edit.placeholder_text = "Clique em «Colar Código» para colar o código do Ctrl+C (COB1:...)"
	if status_label:
		status_label.text = "Clique em «Colar Código» para pegar o código copiado (Ctrl+C) e depois em «Importar»."
	if btn_paste:
		btn_paste.visible = true
	if btn_import:
		btn_import.visible = true
	if btn_copy:
		btn_copy.visible = false
	if OS.has_feature("web"):
		WebClipboardHelper.set_web_paste_listener_active(true)
		set_process(true)
	call_deferred("_try_start_in_game_camera")


func _on_visibility_changed() -> void:
	if not visible:
		_stop_camera()
		if OS.has_feature("web"):
			WebClipboardHelper.set_web_paste_listener_active(false)


func _try_start_in_game_camera() -> void:
	if _mode != "import" or not visible:
		return

	if OS.has_feature("web"):
		_start_web_in_game_camera()
		return

	if "monitoring_feeds" in CameraServer:
		CameraServer.set("monitoring_feeds", true)
	if CameraServer.get_feed_count() > 0:
		_active_feed = CameraServer.get_feed(0)
		if _active_feed != null:
			_active_feed.feed_is_active = true
			var cam_tex := CameraTexture.new()
			cam_tex.camera_feed_id = _active_feed.get_id()
			cam_tex.camera_is_active = true
			if qr_frame:
				qr_frame.visible = true
			if qr_image:
				qr_image.custom_minimum_size = Vector2(200, 140)
				qr_image.texture = cam_tex
				qr_image.visible = true
			if payload_edit:
				payload_edit.custom_minimum_size = Vector2(0, 84)
				payload_edit.size.y = 84.0
			size = Vector2i(520, 510)
			_camera_active = true
			if status_label:
				status_label.text = "Aponte o QR Code para a câmera ou clique em «Colar Código» (Ctrl+C)."


func _start_web_in_game_camera() -> void:
	var js := """
	(function() {
		window._codeOrbsQrState = window._codeOrbsQrState || {
			active: false,
			result: "",
			error: "",
			frameB64: "",
			video: null,
			canvas: null,
			ctx: null,
			stream: null,
			timer: null
		};
		var st = window._codeOrbsQrState;
		st.result = "";
		st.error = "";
		st.frameB64 = "";

		if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
			st.error = "no_camera";
			st.active = false;
			return;
		}

		if (!window.jsQR && !window._jsQrLoading) {
			window._jsQrLoading = true;
			var s = document.createElement('script');
			s.src = 'https://cdn.jsdelivr.net/npm/jsqr@1.4.0/dist/jsQR.min.js';
			document.head.appendChild(s);
		}

		navigator.mediaDevices.getUserMedia({
			video: { facingMode: { ideal: "environment" }, width: { ideal: 320 }, height: { ideal: 240 } },
			audio: false
		}).then(function(stream) {
			st.stream = stream;
			var v = document.createElement('video');
			v.setAttribute('playsinline', 'true');
			v.muted = true;
			v.srcObject = stream;
			v.play();
			st.video = v;
			var c = document.createElement('canvas');
			c.width = 240;
			c.height = 180;
			st.canvas = c;
			st.ctx = c.getContext('2d', { willReadFrequently: true });
			st.active = true;

			var detector = null;
			if ('BarcodeDetector' in window) {
				try { detector = new BarcodeDetector({ formats: ['qr_code'] }); } catch (e) {}
			}

			if (st.timer) clearInterval(st.timer);
			st.timer = setInterval(function() {
				if (!st.active || !st.video || st.video.readyState < 2) return;
				st.ctx.drawImage(st.video, 0, 0, st.canvas.width, st.canvas.height);
				try {
					var dataUrl = st.canvas.toDataURL('image/jpeg', 0.6);
					var comma = dataUrl.indexOf(',');
					if (comma > 0) st.frameB64 = dataUrl.substring(comma + 1);
				} catch (e) {}

				if (window.jsQR) {
					try {
						var imgData = st.ctx.getImageData(0, 0, st.canvas.width, st.canvas.height);
						var code = window.jsQR(imgData.data, imgData.width, imgData.height);
						if (code && code.data) {
							st.result = code.data;
							return;
						}
					} catch (e) {}
				}
				if (detector) {
					detector.detect(st.canvas).then(function(barcodes) {
						if (barcodes && barcodes.length > 0 && barcodes[0].rawValue) {
							st.result = barcodes[0].rawValue;
						}
					}).catch(function() {});
				}
			}, 140);
		}).catch(function() {
			st.error = "no_camera";
			st.active = false;
		});
	})();
	"""
	JavaScriptBridge.eval(js, true)
	_camera_active = true
	_poll_accum = 0.0
	set_process(true)


func _stop_camera() -> void:
	_camera_active = false
	if not (OS.has_feature("web") and visible and _mode == "import"):
		set_process(false)
	if _active_feed != null:
		_active_feed.feed_is_active = false
		_active_feed = null
	if qr_frame and _mode == "import":
		qr_frame.visible = false
	if qr_image and _mode == "import":
		qr_image.texture = null
		qr_image.visible = false
	if OS.has_feature("web"):
		var js_stop := """
		(function() {
			var st = window._codeOrbsQrState;
			if (!st) return;
			st.active = false;
			if (st.timer) { clearInterval(st.timer); st.timer = null; }
			if (st.stream) {
				try { st.stream.getTracks().forEach(function(t) { t.stop(); }); } catch (e) {}
				st.stream = null;
			}
			if (st.video) {
				try { st.video.pause(); st.video.srcObject = null; } catch (e) {}
				st.video = null;
			}
		})();
		"""
		JavaScriptBridge.eval(js_stop, true)


func _process(delta: float) -> void:
	if not visible or _mode != "import":
		set_process(false)
		return
	if OS.has_feature("web"):
		var pasted := WebClipboardHelper.consume_web_paste_event().strip_edges()
		if not pasted.is_empty():
			if payload_edit:
				payload_edit.text = pasted
			if status_label:
				status_label.text = "Código colado via Ctrl+V! Clique em «Importar» para concluir."
	_poll_accum += delta
	if _poll_accum < 0.14:
		return
	_poll_accum = 0.0

	if OS.has_feature("web") and _camera_active:
		var err_str: String = str(JavaScriptBridge.eval("(window._codeOrbsQrState && window._codeOrbsQrState.error) || ''", true))
		if not err_str.is_empty():
			_stop_camera()
			return

		var b64_frame: String = str(JavaScriptBridge.eval("(window._codeOrbsQrState && window._codeOrbsQrState.frameB64) || ''", true))
		if not b64_frame.is_empty() and qr_image:
			var raw_jpg: PackedByteArray = Marshalls.base64_to_raw(b64_frame)
			if not raw_jpg.is_empty():
				var img := Image.new()
				if img.load_jpg_from_buffer(raw_jpg) == OK:
					if not qr_image.visible:
						if qr_frame:
							qr_frame.visible = true
						qr_image.custom_minimum_size = Vector2(200, 140)
						qr_image.visible = true
						if payload_edit:
							payload_edit.custom_minimum_size = Vector2(0, 84)
							payload_edit.size.y = 84.0
						size = Vector2i(520, 510)
						if status_label:
							status_label.text = "Aponte a câmera para o QR Code ou clique em «Colar Código» (Ctrl+C)."
					qr_image.texture = ImageTexture.create_from_image(img)

		var scanned: String = str(JavaScriptBridge.eval("(window._codeOrbsQrState && window._codeOrbsQrState.result) || ''", true)).strip_edges()
		if not scanned.is_empty():
			JavaScriptBridge.eval("if (window._codeOrbsQrState) window._codeOrbsQrState.result = '';", true)
			_on_qr_code_detected(scanned)


func _on_qr_code_detected(scanned_text: String) -> void:
	_stop_camera()
	if payload_edit:
		payload_edit.text = scanned_text
	var decoded: Dictionary = SequenceQrCodec.decode_payload(scanned_text)
	if decoded.get("ok", false):
		import_requested.emit(str(decoded.get("csv", "")))
		hide()
	else:
		if status_label:
			status_label.text = "QR lido, mas formato inválido: " + str(decoded.get("error", "?"))


func _on_paste_pressed() -> void:
	WebClipboardHelper.request_paste(self, _on_paste_clipboard_ready)


func _on_paste_clipboard_ready(clip_raw: String, ok: bool) -> void:
	var clip: String = clip_raw.strip_edges()
	if not ok or clip.is_empty():
		if status_label:
			if OS.has_feature("web"):
				status_label.text = "Use Ctrl+V na caixa de texto abaixo ou clique aqui após permitir o acesso à área de transferência."
			else:
				status_label.text = "Nada encontrado no Ctrl+C (área de transferência vazia)."
		return
	if payload_edit:
		payload_edit.text = clip
	if status_label:
		status_label.text = "Código colado do Ctrl+C! Clique em «Importar» para concluir."


func _on_copy_pressed() -> void:
	var t: String = _payload if not _payload.is_empty() else (payload_edit.text if payload_edit else "")
	if t.strip_edges().is_empty():
		if status_label:
			status_label.text = "Nada para copiar."
		return
	WebClipboardHelper.copy_text(t)
	if status_label:
		status_label.text = "Código copiado para a área de transferência!"
	if btn_copy:
		btn_copy.text = "Copiado!"


func _on_import_pressed() -> void:
	var raw: String = payload_edit.text if payload_edit else ""
	var decoded: Dictionary = SequenceQrCodec.decode_payload(raw)
	if not decoded.get("ok", false):
		if status_label:
			status_label.text = "Erro: " + str(decoded.get("error", "?"))
		return
	_stop_camera()
	import_requested.emit(str(decoded.get("csv", "")))
	hide()
