class_name WebClipboardHelper
extends RefCounted

## Utilitário de área de transferência compatível com Desktop e Web (HTML5/WASM).
## Na Web, DisplayServer.clipboard_get() não acessa texto copiado fora do canvas,
## portanto usa navigator.clipboard, listener de evento 'paste' (Ctrl+V) e overlay DOM <textarea>.


static func copy_text(text: String) -> void:
	DisplayServer.clipboard_set(text)
	if not OS.has_feature("web"):
		return
	var js := """
	(function() {
		var txt = %s;
		if (navigator.clipboard && navigator.clipboard.writeText) {
			navigator.clipboard.writeText(txt).catch(function() {});
		}
		try {
			var ta = document.createElement('textarea');
			ta.value = txt;
			ta.style.position = 'fixed';
			ta.style.left = '-9999px';
			ta.style.top = '-9999px';
			document.body.appendChild(ta);
			ta.focus();
			ta.select();
			document.execCommand('copy');
			document.body.removeChild(ta);
		} catch (e) {}
	})();
	""" % [JSON.stringify(text)]
	JavaScriptBridge.eval(js, true)


static func request_paste(host: Node, callback: Callable) -> void:
	if not OS.has_feature("web"):
		var clip := DisplayServer.clipboard_get()
		callback.call(clip, not clip.strip_edges().is_empty())
		return

	var js := """
	(function() {
		window._codeOrbsClipRead = { done: false, ok: false, text: "" };
		var st = window._codeOrbsClipRead;
		if (navigator.clipboard && navigator.clipboard.readText) {
			navigator.clipboard.readText().then(function(t) {
				st.text = (typeof t === 'string') ? t : "";
				st.ok = st.text.trim().length > 0;
				st.done = true;
			}).catch(function() {
				st.ok = false;
				st.done = true;
			});
		} else {
			st.ok = false;
			st.done = true;
		}
	})();
	"""
	JavaScriptBridge.eval(js, true)

	if host == null or not is_instance_valid(host) or host.get_tree() == null:
		var fb0 := DisplayServer.clipboard_get()
		callback.call(fb0, not fb0.strip_edges().is_empty())
		return

	for _i in range(30):
		await host.get_tree().create_timer(0.05).timeout
		if not is_instance_valid(host):
			return
		var done := bool(JavaScriptBridge.eval("(window._codeOrbsClipRead && window._codeOrbsClipRead.done) || false", true))
		if done:
			var ok := bool(JavaScriptBridge.eval("(window._codeOrbsClipRead && window._codeOrbsClipRead.ok) || false", true))
			var txt := str(JavaScriptBridge.eval("(window._codeOrbsClipRead && window._codeOrbsClipRead.text) || ''", true))
			if ok and not txt.strip_edges().is_empty():
				callback.call(txt, true)
				return
			break

	var fb := DisplayServer.clipboard_get()
	callback.call(fb, not fb.strip_edges().is_empty())


static func set_web_paste_listener_active(active: bool) -> void:
	if not OS.has_feature("web"):
		return
	var flag_js := "true" if active else "false"
	var js := """
	(function() {
		window._codeOrbsPasteListenActive = %s;
		if (!window._codeOrbsPasteListenerInstalled) {
			window._codeOrbsPasteListenerInstalled = true;
			window._codeOrbsLastPasteText = "";
			window.addEventListener('paste', function(e) {
				if (!window._codeOrbsPasteListenActive) return;
				var target = e.target;
				if (target && target.closest && target.closest('#code-orbs-paste-overlay')) return;
				var cd = e.clipboardData || window.clipboardData;
				if (cd && cd.getData) {
					var txt = cd.getData('text/plain');
					if (typeof txt === 'string' && txt.length > 0) {
						window._codeOrbsLastPasteText = txt;
					}
				}
			}, true);
		}
		if (!window._codeOrbsPasteListenActive) {
			window._codeOrbsLastPasteText = "";
		}
	})();
	""" % [flag_js]
	JavaScriptBridge.eval(js, true)


static func consume_web_paste_event() -> String:
	if not OS.has_feature("web"):
		return ""
	var txt := str(JavaScriptBridge.eval("(function(){ var t = window._codeOrbsLastPasteText || ''; window._codeOrbsLastPasteText = ''; return t; })()", true))
	return txt


static func open_web_textarea_overlay(title: String, placeholder: String) -> void:
	if not OS.has_feature("web"):
		return
	var js := """
	(function() {
		var old = document.getElementById('code-orbs-paste-overlay');
		if (old) old.remove();
		window._codeOrbsDomPaste = { state: 'open', text: '' };

		var overlay = document.createElement('div');
		overlay.id = 'code-orbs-paste-overlay';
		overlay.style.cssText = 'position:fixed;inset:0;z-index:99999;background:rgba(18,6,10,0.82);display:flex;align-items:center;justify-content:center;padding:16px;font-family:sans-serif;';

		var card = document.createElement('div');
		card.style.cssText = 'width:min(680px,95vw);background:#7e2b3f;border:3px solid #1f0a10;border-radius:4px;box-shadow:0 8px 24px rgba(0,0,0,0.6);color:#fdf0d6;display:flex;flex-direction:column;overflow:hidden;';

		var hdr = document.createElement('div');
		hdr.textContent = %s;
		hdr.style.cssText = 'background:#4f1a29;border-bottom:2px solid #1f0a10;padding:10px 14px;font-weight:700;font-size:16px;text-align:center;';

		var body = document.createElement('div');
		body.style.cssText = 'padding:12px 14px;display:flex;flex-direction:column;gap:8px;';

		var hint = document.createElement('div');
		hint.textContent = 'Cole o texto completo abaixo (Ctrl+V ou botão direito -> Colar) e clique em Importar:';
		hint.style.cssText = 'font-size:13px;color:#f5f2f0;';

		var ta = document.createElement('textarea');
		ta.rows = 10;
		ta.placeholder = %s;
		ta.style.cssText = 'width:100%%;box-sizing:border-box;background:#38141f;color:#f5f2f0;border:2px solid #d68f57;border-radius:3px;padding:8px;font-family:monospace;font-size:12px;resize:vertical;white-space:pre;overflow:auto;';
		['keydown', 'keyup', 'keypress', 'paste'].forEach(function(evName) {
			ta.addEventListener(evName, function(e) { e.stopPropagation(); });
		});

		var footer = document.createElement('div');
		footer.style.cssText = 'background:#4f1a29;border-top:2px solid #1f0a10;padding:10px 14px;display:flex;justify-content:center;gap:12px;';

		var btnOk = document.createElement('button');
		btnOk.textContent = 'Importar';
		btnOk.style.cssText = 'background:#c24b37;color:#fff;border:2px solid #1f0a10;padding:8px 20px;font-weight:700;cursor:pointer;border-radius:3px;';
		btnOk.onclick = function() {
			window._codeOrbsDomPaste = { state: 'confirmed', text: ta.value || '' };
			overlay.remove();
		};

		var btnCancel = document.createElement('button');
		btnCancel.textContent = 'Cancelar';
		btnCancel.style.cssText = 'background:#5e2230;color:#fff;border:2px solid #1f0a10;padding:8px 16px;font-weight:700;cursor:pointer;border-radius:3px;';
		btnCancel.onclick = function() {
			window._codeOrbsDomPaste = { state: 'cancelled', text: '' };
			overlay.remove();
		};

		body.appendChild(hint);
		body.appendChild(ta);
		footer.appendChild(btnOk);
		footer.appendChild(btnCancel);
		card.appendChild(hdr);
		card.appendChild(body);
		card.appendChild(footer);
		overlay.appendChild(card);
		document.body.appendChild(overlay);
		setTimeout(function() { ta.focus(); }, 30);
	})();
	""" % [JSON.stringify(title), JSON.stringify(placeholder)]
	JavaScriptBridge.eval(js, true)


static func poll_web_textarea_overlay() -> Dictionary:
	if not OS.has_feature("web"):
		return {"state": "none", "text": ""}
	var state := str(JavaScriptBridge.eval("(window._codeOrbsDomPaste && window._codeOrbsDomPaste.state) || 'none'", true))
	if state == "confirmed":
		var txt := str(JavaScriptBridge.eval("(window._codeOrbsDomPaste && window._codeOrbsDomPaste.text) || ''", true))
		JavaScriptBridge.eval("window._codeOrbsDomPaste = { state: 'none', text: '' };", true)
		return {"state": "confirmed", "text": txt}
	if state == "cancelled":
		JavaScriptBridge.eval("window._codeOrbsDomPaste = { state: 'none', text: '' };", true)
		return {"state": "cancelled", "text": ""}
	return {"state": state, "text": ""}


static func close_web_textarea_overlay() -> void:
	if not OS.has_feature("web"):
		return
	JavaScriptBridge.eval("(function(){ var o = document.getElementById('code-orbs-paste-overlay'); if (o) o.remove(); window._codeOrbsDomPaste = { state: 'none', text: '' }; })();", true)
