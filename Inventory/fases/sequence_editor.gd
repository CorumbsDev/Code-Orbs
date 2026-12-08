extends Control

const QR_DIALOG_SCENE := preload("res://Inventory/fases/qr/sequence_qr_dialog.tscn")

@onready var tree: Tree = $Panel/VBoxContainer/HSplitContainer/LeftPanel/Tree
@onready var btn_desfazer: Button = $Panel/VBoxContainer/Header/TitleRow/BtnDesfazer
@onready var btn_refazer_seq_inicial: Button = $Panel/VBoxContainer/Header/TitleRow/BtnRefazerSeqInicial
@onready var btn_definir_principal: Button = $Panel/VBoxContainer/Header/ActionsRow/BtnDefinirPrincipal
@onready var empty_label: Label = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/EmptyLabel
@onready var sequence_editor_ui: VBoxContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/SequenceEditor
@onready var phase_editor_ui: HSplitContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor

# Sequence UI
@onready var file_name_edit: LineEdit = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/SequenceEditor/HBoxContainer/FileNameEdit
@onready var achievements_count_label: Label = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/SequenceEditor/AchievementsCountLabel
@onready var achievements_list_label: Label = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/SequenceEditor/AchievementsListLabel

# Phase UI Containers and Controls
@onready var phase_type_container: HBoxContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/PhaseTypeVBox/PhaseTypeContainer
@onready var check_custom_tutorial: CheckBox = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/TutorialTextVBox/CheckCustomTutorial
@onready var custom_tutorial_container: VBoxContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/TutorialTextVBox/CustomTutorialContainer
@onready var tutorial_title_edit: LineEdit = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/TutorialTextVBox/CustomTutorialContainer/TutorialTitleEdit
@onready var tutorial_text_edit: TextEdit = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/TutorialTextVBox/CustomTutorialContainer/TutorialTextEdit
@onready var grid_mochila: GridContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer
@onready var hbox_mochila: HBoxContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/HBoxMochila
@onready var hbox_valores: HBoxContainer = HBoxContainer.new()
@onready var grid_vals: GridContainer = GridContainer.new()
@onready var binary_panel: VBoxContainer = VBoxContainer.new()
@onready var status_label: Label = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/StatusLabel
@onready var sep_mochila: HSeparator = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/Sep1
@onready var sep_valores: HSeparator = HSeparator.new()
@onready var sep_tools: HSeparator = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/Sep3
@onready var lbl_tools: Label = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/LabelFerramentas
@onready var lbl_csv: Label = Label.new()
@onready var line_edit_csv: LineEdit = LineEdit.new()
@onready var lbl_rnd_pool: Label = Label.new()
@onready var spin_rnd_pool: SpinBox = SpinBox.new()

# Visual Preview and Orb Creator
@onready var visual_preview_vbox: VBoxContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox
@onready var preview_content: VBoxContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox/PreviewContent
@onready var orb_creator_panel: PanelContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox/OrbCreatorPanel
@onready var hbox_type: HBoxContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox/OrbCreatorPanel/VBoxContainer/HBoxType
@onready var option_button_type: OptionButton = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox/OrbCreatorPanel/VBoxContainer/HBoxType/OptionButtonType
@onready var line_edit_value: LineEdit = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox/OrbCreatorPanel/VBoxContainer/HBoxValue/LineEditValue
@onready var btn_add_pool: Button = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox/OrbCreatorPanel/VBoxContainer/HBoxButtons/BtnAddPool
@onready var btn_add_solution: Button = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/VisualPreviewVBox/OrbCreatorPanel/VBoxContainer/HBoxButtons/BtnAddSolution

@onready var sep_star: HSeparator = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/SepStar
@onready var lbl_star: Label = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/LabelStarHeader
@onready var star_grid: GridContainer = $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/StarGrid

# For passing to panels
@onready var ui_elements = {
	"spin_cap": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer/SpinCap,
	"lbl_cap": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer/LblCap,
	"spin_slots_m": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer/SpinSlotsM,
	"spin_slots_p": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer/SpinSlotsP,
	"spin_cols": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer/SpinCols,
	"spin_min": SpinBox.new(),
	"spin_max": SpinBox.new(),
	"line_edit_csv": line_edit_csv,
	"spin_rnd_pool": spin_rnd_pool,
	"check_float": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/CheckFloat,
	"check_double": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/CheckDouble,
	"check_short": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/CheckShort,
	"check_fp8": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/CheckFP8,
	"check_fp16": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/CheckFP16,
	"check_fp_cust": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/CheckFPCust,
	"check_calc": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/CheckCalc,
	"spin_bin_left": SpinBox.new(),
	"spin_bin_right": SpinBox.new(),
	"spin_star2_moves": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/StarGrid/SpinStar2Moves,
	"lbl_star3_solution": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/StarGrid/LblStar3Solution,
	"line_edit_star3_solution": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/StarGrid/LineEditStar3Solution,
	"opt_slot_bytes": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer/OptSlotBytes,
	"lbl_slot_bytes": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/GridContainer/LblSlotBytes,
	"configs_vbox": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox,
	"hbox_mochila": $Panel/VBoxContainer/HSplitContainer/RightPanel/VBoxContainer/PhaseEditor/ConfigsVBox/HBoxMochila
}

var file_manager: SequenceFileManager
var panels: Dictionary = {}

const MAX_UNDO_STEPS := 40

var _root: TreeItem
var _selected_item: TreeItem
var _is_updating_ui: bool = false
var _active_phase_step: PhaseSequenceStep = null
var _active_phase_parent_file: String = ""
var _last_rnd_pool_size: int = -1

var _undo_stack: Array[Dictionary] = []
var _is_restoring_undo: bool = false
var _suppress_undo_push: bool = false
var _last_text_undo_ms: int = 0
var _last_text_undo_key: String = ""

var preview_mochila: Node = null
var preview_bancada: Node = null
var _qr_dialog: AcceptDialog = null
var _csv_import_layer: CanvasLayer = null
var _csv_import_edit: TextEdit = null
var _csv_import_status: Label = null
var _csv_web_polling: bool = false

func _ready() -> void:
	if btn_add_pool and not btn_add_pool.pressed.is_connected(_on_btn_add_pool_pressed):
		btn_add_pool.pressed.connect(_on_btn_add_pool_pressed)
	if btn_add_solution and not btn_add_solution.pressed.is_connected(_on_btn_add_solution_pressed):
		btn_add_solution.pressed.connect(_on_btn_add_solution_pressed)
	
	call_deferred("_setup_preview_grids")
	
	file_manager = SequenceFileManager.new()
	ui_elements["trigger_save_callback"] = Callable(self, "_on_param_changed")

	var hbox_calc_uses: HBoxContainer = HBoxContainer.new()
	hbox_calc_uses.name = "HBoxCalcUses"
	var lbl_calc_uses: Label = Label.new()
	lbl_calc_uses.text = "Limite de usos da Calculadora (0 = ilimitado):"
	var spin_calc_uses: SpinBox = SpinBox.new()
	spin_calc_uses.min_value = 0
	spin_calc_uses.max_value = 99
	spin_calc_uses.step = 1
	spin_calc_uses.value = 1
	spin_calc_uses.value_changed.connect(_on_param_changed)
	hbox_calc_uses.add_child(lbl_calc_uses)
	hbox_calc_uses.add_child(spin_calc_uses)
	var cfg_vbox: VBoxContainer = ui_elements.configs_vbox
	if cfg_vbox and ui_elements.check_calc:
		cfg_vbox.add_child(hbox_calc_uses)
		cfg_vbox.move_child(hbox_calc_uses, ui_elements.check_calc.get_index() + 1)
	ui_elements["hbox_calc_uses"] = hbox_calc_uses
	ui_elements["spin_calc_uses"] = spin_calc_uses
	panels[PhaseSequenceStep.Kind.MOCHILA] = MochilaConfigPanel.new(ui_elements)
	panels[PhaseSequenceStep.Kind.TYPE_BOX] = TypeboxConfigPanel.new(ui_elements)
	panels[PhaseSequenceStep.Kind.RAW_MOCHILA] = RawConfigPanel.new(ui_elements)
	panels[PhaseSequenceStep.Kind.BINARIO] = BinaryConfigPanel.new(ui_elements)
	panels[PhaseSequenceStep.Kind.CONVERSAO] = ConversionConfigPanel.new(ui_elements)
	
	tree.columns = 1
	_root = tree.create_item()
	if line_edit_csv and not line_edit_csv.focus_exited.is_connected(_on_csv_focus_exited):
		line_edit_csv.focus_exited.connect(_on_csv_focus_exited)
	
	if check_custom_tutorial and not check_custom_tutorial.toggled.is_connected(_on_check_custom_tutorial_toggled):
		check_custom_tutorial.toggled.connect(_on_check_custom_tutorial_toggled)
	
	if tutorial_title_edit and not tutorial_title_edit.text_changed.is_connected(_on_tutorial_text_changed):
		tutorial_title_edit.text_changed.connect(_on_tutorial_text_changed)
	
	if tutorial_text_edit and not tutorial_text_edit.text_changed.is_connected(_on_tutorial_text_changed):
		tutorial_text_edit.text_changed.connect(_on_tutorial_text_changed)

	var opt_slot: OptionButton = ui_elements.opt_slot_bytes
	if opt_slot and opt_slot.item_count == 0:
		opt_slot.add_item("4 bytes (palavra)", 4)
		opt_slot.add_item("1 byte (célula)", 1)
	if opt_slot and not opt_slot.item_selected.is_connected(_on_slot_bytes_selected):
		opt_slot.item_selected.connect(_on_slot_bytes_selected)
	
	_configure_phase_type_options()
	
	_load_all_sequences()
	_show_empty()

	_qr_dialog = QR_DIALOG_SCENE.instantiate()
	add_child(_qr_dialog)
	_qr_dialog.import_requested.connect(_on_qr_import_requested)
	
	_apply_editor_button_icons()
	_update_undo_button_state()
	_refresh_principal_ui()
	set_process(false)
	PanelArtLoader.skin_all_buttons(self)
	PanelArtLoader.apply_background(self)


func _exit_tree() -> void:
	if _csv_web_polling:
		_csv_web_polling = false
		WebClipboardHelper.set_web_paste_listener_active(false)
		WebClipboardHelper.close_web_textarea_overlay()


func _process(_delta: float) -> void:
	if not _csv_web_polling:
		set_process(false)
		return
	var pasted := WebClipboardHelper.consume_web_paste_event()
	if not pasted.is_empty() and _csv_import_edit != null:
		_csv_import_edit.text = _sanitize_csv_text(pasted)
		if _csv_import_status:
			_csv_import_status.text = "CSV colado via Ctrl+V! Clique em «Importar»."
	var dom_res := WebClipboardHelper.poll_web_textarea_overlay()
	var state := str(dom_res.get("state", "none"))
	if state == "confirmed":
		var txt := _sanitize_csv_text(str(dom_res.get("text", "")))
		if _csv_import_edit != null:
			_csv_import_edit.text = txt
		_try_import_from_csv_dialog(txt)
	elif state == "cancelled":
		if _csv_import_status:
			_csv_import_status.text = "Cole o texto CSV abaixo (Ctrl+V) e clique em «Importar»."


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		var kev := event as InputEventKey
		if kev.ctrl_pressed and not kev.shift_pressed and not kev.alt_pressed and kev.keycode == KEY_Z:
			var focus_owner := get_viewport().gui_get_focus_owner()
			if not (focus_owner is LineEdit or focus_owner is TextEdit):
				_on_btn_desfazer_pressed()
				get_viewport().set_input_as_handled()


func _apply_editor_button_icons() -> void:
	var map := {
		"Panel/VBoxContainer/Header/TitleRow/BtnDesfazer": "undo",
		"Panel/VBoxContainer/Header/TitleRow/BtnRefazerSeqInicial": "reset",
		"Panel/VBoxContainer/Header/ActionsRow/BtnExportarCSV": "copy",
		"Panel/VBoxContainer/Header/ActionsRow/BtnImportarCSV": "paste",
		"Panel/VBoxContainer/Header/ActionsRow/BtnExportarQR": "qr",
		"Panel/VBoxContainer/Header/ActionsRow/BtnImportarQR": "camera",
		"Panel/VBoxContainer/Header/ActionsRow/BtnDefinirPrincipal": "star",
		"Panel/VBoxContainer/Header/ActionsRow/BtnSalvarTudo": "save",
		"Panel/VBoxContainer/Header/ActionsRow/BtnJogar": "play",
		"Panel/VBoxContainer/HSplitContainer/LeftPanel/Toolbar/BtnDelete": "trash",
		"Panel/VBoxContainer/HSplitContainer/LeftPanel/Toolbar/BtnMoveUp": "up",
		"Panel/VBoxContainer/HSplitContainer/LeftPanel/Toolbar/BtnMoveDown": "down",
	}
	for path in map.keys():
		var btn := get_node_or_null(str(path)) as Button
		if btn:
			btn.icon = UiIcons.get_icon(str(map[path]))
			if btn.text == "":
				btn.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER

var _phase_button_group: ButtonGroup = null

func _configure_phase_type_options() -> void:
	for child in phase_type_container.get_children():
		child.queue_free()
	
	_phase_button_group = ButtonGroup.new()
	
	_add_phase_option("Mochila", PhaseSequenceStep.Kind.MOCHILA)
	if PhaseSequenceStep.binary_phases_enabled():
		_add_phase_option("Binário", PhaseSequenceStep.Kind.BINARIO)
	_add_phase_option("Tipagem", PhaseSequenceStep.Kind.TYPE_BOX)
	_add_phase_option("Mochila + Tipagem", PhaseSequenceStep.Kind.RAW_MOCHILA)
	if PhaseSequenceStep.conversion_phases_enabled():
		_add_phase_option("Conversão", PhaseSequenceStep.Kind.CONVERSAO)

const PHASE_PRINTS: Dictionary = {
	PhaseSequenceStep.Kind.MOCHILA: "res://Inventory/Art/prints/mochila.png",
	PhaseSequenceStep.Kind.TYPE_BOX: "res://Inventory/Art/prints/tipagem.png",
	PhaseSequenceStep.Kind.RAW_MOCHILA: "res://Inventory/Art/prints/hibrida.png",
}

static func _load_phase_print_texture(kind: PhaseSequenceStep.Kind) -> Texture2D:
	var path: String = PHASE_PRINTS.get(kind, "")
	if path.is_empty():
		return null
	if ResourceLoader.exists(path):
		var res = load(path)
		if res is Texture2D:
			return res
	var global_path := ProjectSettings.globalize_path(path)
	if FileAccess.file_exists(global_path):
		var img := Image.new()
		if img.load(global_path) == OK:
			return ImageTexture.create_from_image(img)
	if FileAccess.file_exists(path):
		var img := Image.new()
		if img.load(path) == OK:
			return ImageTexture.create_from_image(img)
	return null


func _add_phase_option(text: String, kind: PhaseSequenceStep.Kind) -> void:
	var vbox = VBoxContainer.new()
	vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	
	var preview_panel = Panel.new()
	preview_panel.name = "PreviewPanel"
	preview_panel.custom_minimum_size = Vector2(0, 110)
	preview_panel.clip_contents = true
	preview_panel.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.10, 0.12, 0.16, 0.95)
	sb.border_color = Color(0.35, 0.45, 0.60, 0.8)
	sb.set_border_width_all(2)
	sb.set_corner_radius_all(8)
	preview_panel.add_theme_stylebox_override("panel", sb)
	
	var texture_rect = TextureRect.new()
	texture_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	texture_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	texture_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_panel.add_child(texture_rect)
	
	var lbl_empty = Label.new()
	lbl_empty.text = "[Print]"
	lbl_empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_empty.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl_empty.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	lbl_empty.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_panel.add_child(lbl_empty)
	
	var tex := _load_phase_print_texture(kind)
	if tex != null:
		texture_rect.texture = tex
		lbl_empty.visible = false
	else:
		lbl_empty.visible = true
	
	vbox.add_child(preview_panel)
	
	var btn = Button.new()
	btn.text = text
	btn.toggle_mode = true
	btn.button_group = _phase_button_group
	btn.set_meta("kind", kind)
	btn.pressed.connect(_on_phase_type_button_pressed.bind(kind))
	vbox.add_child(btn)
	
	preview_panel.gui_input.connect(func(event: InputEvent) -> void:
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			btn.button_pressed = true
			_on_phase_type_button_pressed(kind)
	)
	
	var desc_label = Label.new()
	desc_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	desc_label.add_theme_color_override("font_color", Color(0.8, 0.8, 0.8))
	desc_label.add_theme_font_size_override("font_size", 15)
	desc_label.text = _get_phase_desc(kind)
	vbox.add_child(desc_label)
	
	vbox.set_meta("kind", kind)
	vbox.set_meta("btn", btn)
	
	phase_type_container.add_child(vbox)

func _get_phase_desc(kind: PhaseSequenceStep.Kind) -> String:
	match kind:
		PhaseSequenceStep.Kind.MOCHILA:
			return "Mochila Clássica\nNeste desafio, você precisará preencher os slots de memória da mochila utilizando diferentes itens. Tenha muito cuidado para não ultrapassar o limite máximo de bytes disponíveis. A gestão eficiente é a chave!"
		PhaseSequenceStep.Kind.TYPE_BOX:
			return "Caixas de Tipagem\nTeste seus conhecimentos! Sua missão é analisar cada valor e alocá-lo na caixa que corresponde ao seu tipo correto (inteiros, reais, textos). Um exercício essencial para fixar os fundamentos."
		PhaseSequenceStep.Kind.RAW_MOCHILA:
			return "Mochila + Tipagem\nUma variação desafiadora da mochila clássica. Aqui, os tipos originais dos itens estão ocultos. Você precisará deduzir o tamanho em bytes de cada elemento antes de alocá-los, exigindo muito raciocínio."
		PhaseSequenceStep.Kind.BINARIO:
			return "Desafio Binário\nMergulhe na linguagem das máquinas! Neste puzzle, você deverá manipular e ajustar os bits individuais (0s e 1s) até que a combinação corresponda exatamente ao número decimal alvo exigido."
		PhaseSequenceStep.Kind.CONVERSAO:
			return "Mestre da Conversão\nPratique suas habilidades matemáticas realizando conversões diretas e precisas entre o sistema decimal tradicional e as representações binárias de baixo nível."
	return ""


func _get_default_tutorial(kind: PhaseSequenceStep.Kind) -> Dictionary:
	match kind:
		PhaseSequenceStep.Kind.MOCHILA:
			return {"title": "Mochila Clássica", "body": "Neste desafio, você precisará preencher os slots de memória da mochila utilizando diferentes itens. Tenha muito cuidado para não ultrapassar o limite máximo de bytes disponíveis. A gestão eficiente é a chave!"}
		PhaseSequenceStep.Kind.TYPE_BOX:
			return {"title": "Caixas de Tipagem", "body": "Teste seus conhecimentos! Sua missão é analisar cada valor e alocá-lo na caixa que corresponde ao seu tipo correto (inteiros, reais, textos). Um exercício essencial para fixar os fundamentos."}
		PhaseSequenceStep.Kind.RAW_MOCHILA:
			return {"title": "Mochila + Tipagem", "body": "Uma variação desafiadora da mochila clássica. Aqui, os tipos originais dos itens estão ocultos. Você precisará deduzir o tamanho em bytes de cada elemento antes de alocá-los, exigindo muito raciocínio."}
		PhaseSequenceStep.Kind.BINARIO:
			return {"title": "Desafio Binário", "body": "Mergulhe na linguagem das máquinas! Neste puzzle, você deverá manipular e ajustar os bits individuais (0s e 1s) até que a combinação corresponda exatamente ao número decimal alvo exigido."}
		PhaseSequenceStep.Kind.CONVERSAO:
			return {"title": "Mestre da Conversão", "body": "Pratique suas habilidades matemáticas realizando conversões diretas e precisas entre o sistema decimal tradicional e as representações binárias de baixo nível."}
	return {"title": "", "body": ""}


func _setup_preview_grids() -> void:
	if preview_mochila == null:
		preview_mochila = preload("res://Inventory/InventoryGrid.tscn").instantiate()
		preview_content.add_child(preview_mochila)
		preview_mochila.custom_minimum_size = Vector2(0, 200) # give it some space
	if preview_bancada == null:
		preview_bancada = preload("res://Inventory/InventoryGrid.tscn").instantiate()
		preview_content.add_child(preview_bancada)
		preview_bancada.custom_minimum_size = Vector2(0, 200)

	
func _load_all_sequences() -> void:
	for c in _root.get_children():
		c.free()
	
	var sequences = file_manager.load_all_sequences()
	var keys = file_manager.get_ordered_sequence_names()
	for file_name in keys:
		_add_sequence_to_tree(file_name, sequences[file_name])

func _apply_sequence_item_style(seq_item: TreeItem, file_name: String, active_file: String) -> void:
	if seq_item == null:
		return
	var is_principal := (file_name == active_file)
	seq_item.set_icon(0, UiIcons.get_icon("star" if is_principal else "folder"))
	seq_item.set_text(0, file_name.replace(".tres", "") + (" (Principal)" if is_principal else ""))
	if is_principal:
		seq_item.set_custom_color(0, Color(1.0, 0.88, 0.45, 1.0))
	else:
		seq_item.clear_custom_color(0)


func _get_selected_sequence_file() -> String:
	var sel := _selected_item if _selected_item != null else tree.get_selected()
	if sel == null:
		return ""
	var meta = sel.get_metadata(0)
	if not (meta is Dictionary):
		return ""
	var mtype := str(meta.get("type", ""))
	if mtype == "sequence":
		return str(meta.get("file", ""))
	if mtype == "phase":
		return str(meta.get("parent_file", ""))
	return ""


func _refresh_principal_ui() -> void:
	if file_manager == null or _root == null:
		return
	var active_file := file_manager.get_active_play_sequence_file()
	for seq_item in _root.get_children():
		var meta = seq_item.get_metadata(0)
		if meta is Dictionary and meta.get("type", "") == "sequence":
			_apply_sequence_item_style(seq_item, str(meta.get("file", "")), active_file)
	if btn_definir_principal == null:
		return
	var sel_file := _get_selected_sequence_file()
	if sel_file.is_empty():
		btn_definir_principal.disabled = true
		btn_definir_principal.text = "Tornar Principal"
		btn_definir_principal.tooltip_text = "Selecione uma sequência para definir como principal (usada no botão Começar)"
	elif sel_file == active_file:
		btn_definir_principal.disabled = true
		btn_definir_principal.text = "Principal"
		btn_definir_principal.tooltip_text = "Esta sequência já é a principal (usada ao clicar em Começar no menu)"
	else:
		btn_definir_principal.disabled = false
		btn_definir_principal.text = "Tornar Principal"
		btn_definir_principal.tooltip_text = "Definir esta sequência como principal (usada ao clicar em Começar no menu)"


func _add_sequence_to_tree(file_name: String, seq_list: PhaseSequenceList) -> TreeItem:
	var seq_item = tree.create_item(_root)
	seq_item.set_metadata(0, {"type": "sequence", "file": file_name, "data": seq_list})
	seq_item.set_collapsed(false)
	_apply_sequence_item_style(seq_item, file_name, file_manager.get_active_play_sequence_file())
	
	var i = 1
	for step in seq_list.steps:
		_add_phase_to_tree(seq_item, step, i)
		i += 1
		
	return seq_item

func _add_phase_to_tree(parent: TreeItem, step: PhaseSequenceStep, index: int) -> TreeItem:
	var phase_item = tree.create_item(parent)
	phase_item.set_icon(0, UiIcons.get_icon("file"))
	phase_item.set_text(0, _phase_tree_label(step, index))
	phase_item.set_metadata(0, {"type": "phase", "step": step, "parent_file": parent.get_metadata(0).file})
	return phase_item

func _on_tree_item_selected() -> void:
	_flush_active_phase_editor()
	_selected_item = tree.get_selected()
	if not _selected_item:
		_show_empty()
		return
		
	var meta = _selected_item.get_metadata(0)
	if not meta:
		return
		
	_is_updating_ui = true
	
	if meta.type == "sequence":
		_active_phase_step = null
		_active_phase_parent_file = ""
		_show_sequence_editor(meta.file)
	elif meta.type == "phase":
		_active_phase_parent_file = meta.parent_file
		_active_phase_step = meta.step
		_show_phase_editor(meta.step)
		
	_is_updating_ui = false
	_refresh_principal_ui()

func _show_empty() -> void:
	_active_phase_step = null
	_active_phase_parent_file = ""
	empty_label.visible = true
	sequence_editor_ui.visible = false
	phase_editor_ui.visible = false
	_refresh_principal_ui()

func _show_sequence_editor(file_name: String) -> void:
	empty_label.visible = false
	sequence_editor_ui.visible = true
	phase_editor_ui.visible = false
	file_name_edit.text = file_name.replace(".tres", "")
	_update_sequence_achievements_ui(file_name)


func _update_sequence_achievements_ui(file_name: String = "") -> void:
	if achievements_count_label == null:
		return
	if file_name.is_empty():
		if _selected_item and _selected_item.get_metadata(0).type == "sequence":
			file_name = _selected_item.get_metadata(0).file
		elif _selected_item and _selected_item.get_parent():
			var pmeta = _selected_item.get_parent().get_metadata(0)
			if pmeta and pmeta.type == "sequence":
				file_name = pmeta.file
	if file_name.is_empty() or not file_manager.sequences.has(file_name):
		achievements_count_label.text = "Conquistas possíveis nesta sequência: —"
		if achievements_list_label:
			achievements_list_label.text = ""
		return
	var seq_list: PhaseSequenceList = file_manager.sequences[file_name]
	var report: Dictionary = AchievementManager.analyze_sequence_steps(seq_list.steps)
	achievements_count_label.text = "Conquistas possíveis nesta sequência: %d / %d" % [
		int(report.get("count", 0)),
		int(report.get("total", 0)),
	]
	if achievements_list_label:
		var names: Array = report.get("reachable_names", [])
		if names.is_empty():
			achievements_list_label.text = "Nenhuma com as configurações atuais.\nDica: habilite tipagem (Type Box/RAW), vários tipos, conversor e/ou calculadora."
		else:
			var lines: PackedStringArray = PackedStringArray()
			for n in names:
				lines.append("• " + str(n))
			achievements_list_label.text = "\n".join(lines)

func _show_phase_editor(step: PhaseSequenceStep) -> void:
	empty_label.visible = false
	sequence_editor_ui.visible = false
	phase_editor_ui.visible = true
	_update_phase_type_ui(step.kind)
	
	check_custom_tutorial.button_pressed = step.use_custom_tutorial
	custom_tutorial_container.visible = step.use_custom_tutorial
	
	var def_t := _get_default_tutorial(step.kind)
	
	if step.custom_tutorial_title.is_empty():
		step.custom_tutorial_title = def_t["title"]
	
	if step.custom_tutorial_text.is_empty():
		step.custom_tutorial_text = def_t["body"]
	elif step.custom_tutorial_text.begins_with("[center][b]"):
		var end_b = step.custom_tutorial_text.find("[/center]")
		if end_b != -1:
			var stripped = step.custom_tutorial_text.substr(end_b + 9).strip_edges()
			step.custom_tutorial_text = stripped
	
	if tutorial_title_edit.text != step.custom_tutorial_title:
		tutorial_title_edit.text = step.custom_tutorial_title
		
	if tutorial_text_edit.text != step.custom_tutorial_text:
		tutorial_text_edit.text = step.custom_tutorial_text
	
	if panels.has(step.kind):
		var panel = panels[step.kind]
		panel.show_data(step)
		
		_update_preview_grids()
		_apply_visibility_rules(panel.get_visibility_rules())
	
	if step.kind == PhaseSequenceStep.Kind.MOCHILA:
		_last_rnd_pool_size = int(ui_elements.spin_rnd_pool.value)
	else:
		_last_rnd_pool_size = -1

func _update_phase_type_ui(kind: PhaseSequenceStep.Kind) -> void:
	var found = false
	for vbox in phase_type_container.get_children():
		var btn: Button = vbox.get_meta("btn")
		var is_sel: bool = (vbox.get_meta("kind") == kind)
		btn.button_pressed = is_sel
		var p_panel := vbox.get_node_or_null("PreviewPanel") as Panel
		if p_panel:
			var sb := p_panel.get_theme_stylebox("panel") as StyleBoxFlat
			if sb:
				if is_sel:
					sb.border_color = Color(1.0, 0.82, 0.35, 1.0)
					sb.set_border_width_all(3)
				else:
					sb.border_color = Color(0.35, 0.45, 0.60, 0.8)
					sb.set_border_width_all(2)
		if is_sel:
			found = true
			
	if not found:
		if kind == PhaseSequenceStep.Kind.BINARIO:
			_set_status("Fase Binário desabilitada no jogo. Escolha outro tipo acima.")
		elif kind == PhaseSequenceStep.Kind.CONVERSAO:
			_set_status("Fase Conversão desabilitada no jogo. Escolha outro tipo acima.")
		if phase_type_container.get_child_count() > 0:
			var first_vbox = phase_type_container.get_child(0)
			first_vbox.get_meta("btn").button_pressed = true
			kind = first_vbox.get_meta("kind")

func _apply_visibility_rules(rules: Dictionary) -> void:
	ui_elements.spin_cap.visible = rules.get("spin_cap", true)
	ui_elements.lbl_cap.visible = rules.get("lbl_cap", true)
	
	grid_mochila.visible = rules.get("grid_mochila", true)
	hbox_mochila.visible = rules.get("hbox_mochila", true)
	sep_mochila.visible = rules.get("sep_mochila", true)
	hbox_valores.visible = rules.get("hbox_valores", true)
	grid_vals.visible = rules.get("grid_vals", true)
	sep_valores.visible = rules.get("sep_valores", true)
	lbl_csv.visible = rules.get("lbl_csv", true)
	line_edit_csv.visible = rules.get("line_edit_csv", true)
	lbl_rnd_pool.visible = rules.get("lbl_rnd_pool", true)
	spin_rnd_pool.visible = rules.get("spin_rnd_pool", true)
	sep_tools.visible = rules.get("sep_tools", true)
	lbl_tools.visible = rules.get("lbl_tools", true)
	ui_elements.check_float.visible = rules.get("check_float", true)
	ui_elements.check_double.visible = rules.get("check_double", true)
	ui_elements.check_short.visible = rules.get("check_short", true)
	ui_elements.check_fp8.visible = rules.get("check_fp8", true)
	ui_elements.check_fp16.visible = rules.get("check_fp16", true)
	ui_elements.check_fp_cust.visible = rules.get("check_fp_cust", true)
	ui_elements.check_calc.visible = rules.get("check_calc", true)
	if ui_elements.has("hbox_calc_uses") and ui_elements.hbox_calc_uses:
		ui_elements.hbox_calc_uses.visible = bool(rules.get("check_calc", false)) and ui_elements.check_calc.button_pressed
	binary_panel.visible = rules.get("binary_panel", false)
	
	var sg = rules.get("star_grid", false)
	sep_star.visible = sg
	lbl_star.visible = sg
	star_grid.visible = sg
	
	lbl_csv.text = rules.get("lbl_csv_text", "")
	line_edit_csv.placeholder_text = rules.get("line_edit_csv_placeholder", "")
	lbl_rnd_pool.text = rules.get("lbl_rnd_pool_text", "")
	if rules.has("lbl_star3_text") and ui_elements.has("lbl_star3_solution") and ui_elements.lbl_star3_solution:
		ui_elements.lbl_star3_solution.text = rules.get("lbl_star3_text")
	elif ui_elements.has("lbl_star3_solution") and ui_elements.lbl_star3_solution:
		ui_elements.lbl_star3_solution.text = "Melhor Solução (CSV):"
	if rules.has("line_edit_star3_placeholder") and ui_elements.has("line_edit_star3_solution") and ui_elements.line_edit_star3_solution:
		ui_elements.line_edit_star3_solution.placeholder_text = rules.get("line_edit_star3_placeholder")
	elif ui_elements.has("line_edit_star3_solution") and ui_elements.line_edit_star3_solution:
		ui_elements.line_edit_star3_solution.placeholder_text = "Ex: 42_i, 3.14_f"
	var show_slot: bool = bool(rules.get("opt_slot_bytes", false))
	if ui_elements.has("lbl_slot_bytes") and ui_elements.lbl_slot_bytes:
		ui_elements.lbl_slot_bytes.visible = show_slot
	if ui_elements.has("opt_slot_bytes") and ui_elements.opt_slot_bytes:
		ui_elements.opt_slot_bytes.visible = show_slot
		
	if hbox_type and is_instance_valid(hbox_type):
		hbox_type.visible = rules.get("hbox_type", true)

	if panels.has(PhaseSequenceStep.Kind.TYPE_BOX):
		var tb_p = panels[PhaseSequenceStep.Kind.TYPE_BOX]
		if "typebox_grid" in tb_p and is_instance_valid(tb_p.typebox_grid):
			tb_p.typebox_grid.visible = (_active_phase_step != null and _active_phase_step.kind == PhaseSequenceStep.Kind.TYPE_BOX)

func _kind_label(kind: PhaseSequenceStep.Kind) -> String:
	match kind:
		PhaseSequenceStep.Kind.BINARIO: return "Binário"
		PhaseSequenceStep.Kind.TYPE_BOX: return "Tipagem"
		PhaseSequenceStep.Kind.RAW_MOCHILA: return "Mochila+RAW"
		PhaseSequenceStep.Kind.CONVERSAO: return "Conversão"
		_: return "Mochila"


func _step_slot_bytes(step: PhaseSequenceStep) -> int:
	if step == null:
		return 4
	match step.kind:
		PhaseSequenceStep.Kind.MOCHILA:
			if step.config_mochila:
				return MemoryLayout.normalize_slot_bytes(step.config_mochila.slot_bytes)
		PhaseSequenceStep.Kind.RAW_MOCHILA:
			if step.config_raw_mochila:
				return MemoryLayout.normalize_slot_bytes(step.config_raw_mochila.slot_bytes)
		PhaseSequenceStep.Kind.TYPE_BOX:
			if step.config_type_box:
				return MemoryLayout.normalize_slot_bytes(step.config_type_box.slot_bytes)
		_:
			return 4
	return 4


func _phase_label(step: PhaseSequenceStep) -> String:
	var base := _kind_label(step.kind)
	if _step_slot_bytes(step) == 1:
		return base + " · slot 1B"
	return base


## Texto do item no explorador: título da fase, ou "Fase N" se vazio.
func _phase_tree_label(step: PhaseSequenceStep, index: int) -> String:
	var title := ""
	if step != null:
		title = step.custom_tutorial_title.strip_edges()
	if title.is_empty():
		title = "Fase %d" % index
	return title


func _refresh_selected_phase_label() -> void:
	var sel := tree.get_selected()
	if sel == null or sel.get_metadata(0) == null or sel.get_metadata(0).type != "phase":
		return
	var step: PhaseSequenceStep = sel.get_metadata(0).step
	sel.set_text(0, _phase_tree_label(step, sel.get_index() + 1))

func _flush_active_phase_editor() -> void:
	if _active_phase_step == null or _active_phase_parent_file == "":
		return
	_apply_ui_to_step(_active_phase_step)
	file_manager.save_sequence(_active_phase_parent_file, file_manager.sequences[_active_phase_parent_file])
	_update_sequence_achievements_ui(_active_phase_parent_file)
	_set_status("Salvo: " + _active_phase_parent_file)

func _apply_ui_to_step(step: PhaseSequenceStep) -> void:
	if step == null: return
	step.use_custom_tutorial = check_custom_tutorial.button_pressed
	step.custom_tutorial_title = tutorial_title_edit.text
	step.custom_tutorial_text = tutorial_text_edit.text
	if panels.has(step.kind):
		var panel = panels[step.kind]
		if step.kind == PhaseSequenceStep.Kind.MOCHILA:
			_last_rnd_pool_size = panel.apply_to_step(step, _last_rnd_pool_size)
		else:
			panel.apply_to_step(step)

func _set_status(msg: String) -> void:
	if status_label: status_label.text = msg

func _on_btn_nova_seq_pressed() -> void:
	_push_undo_snapshot("Nova sequência")
	var base_name = "Nova_Sequencia"
	var i = 1
	var file_name = base_name + ".tres"
	while file_manager.sequences.has(file_name):
		file_name = base_name + "_" + str(i) + ".tres"
		i += 1
	var seq = file_manager.create_new_sequence(file_name)
	var item = _add_sequence_to_tree(file_name, seq)
	item.select(0)

func _on_btn_nova_fase_pressed() -> void:
	var sel = tree.get_selected()
	if not sel: return
	
	_push_undo_snapshot("Nova fase")
	var seq_item = sel if sel.get_metadata(0).type == "sequence" else sel.get_parent()
	var meta = seq_item.get_metadata(0)
	var seq_list: PhaseSequenceList = meta.data
	
	var new_step = PhaseSequenceStep.new()
	new_step.kind = PhaseSequenceStep.Kind.MOCHILA
	new_step.config_mochila = ConfigGenerator.generate_knapsack_config()
	seq_list.steps.append(new_step)
	
	_add_phase_to_tree(seq_item, new_step, seq_list.steps.size())
	file_manager.save_sequence(meta.file, seq_list)
	_update_sequence_achievements_ui(meta.file)

func _on_btn_delete_pressed() -> void:
	var sel = tree.get_selected()
	if not sel: return
	
	var meta = sel.get_metadata(0)
	if meta.type == "sequence":
		_push_undo_snapshot("Excluir sequência")
		var file: String = str(meta.file)
		var was_active: bool = (file == file_manager.get_active_play_sequence_file())
		file_manager.delete_sequence(file)
		if file == SequenceFileManager.DEFAULT_PLAY_SEQUENCE_FILE or was_active:
			_load_all_sequences()
		else:
			sel.free()
		_show_empty()
	elif meta.type == "phase":
		_push_undo_snapshot("Excluir fase")
		var seq_item = sel.get_parent()
		var seq_meta = seq_item.get_metadata(0)
		var seq_list: PhaseSequenceList = seq_meta.data
		seq_list.steps.erase(meta.step)
		sel.free()
		
		var i = 1
		for c in seq_item.get_children():
			var step = c.get_metadata(0).step
			c.set_text(0, _phase_tree_label(step, i))
			i += 1
			
		file_manager.save_sequence(seq_meta.file, seq_list)
		_update_sequence_achievements_ui(seq_meta.file)
		_show_empty()

func _on_btn_move_up_pressed() -> void:
	if not _selected_item: return
	var meta = _selected_item.get_metadata(0)
	if not meta or meta.type != "phase": return
	
	var parent_file = meta.parent_file
	var step = meta.step
	var seq_list = file_manager.sequences[parent_file] as PhaseSequenceList
	
	var idx = seq_list.steps.find(step)
	if idx > 0:
		_push_undo_snapshot("Reordenar fase")
		seq_list.steps.remove_at(idx)
		seq_list.steps.insert(idx - 1, step)
		file_manager.save_sequence(parent_file, seq_list)
		_load_all_sequences()
		_reselect_item(parent_file, step)

func _on_btn_move_down_pressed() -> void:
	if not _selected_item: return
	var meta = _selected_item.get_metadata(0)
	if not meta or meta.type != "phase": return
	
	var parent_file = meta.parent_file
	var step = meta.step
	var seq_list = file_manager.sequences[parent_file] as PhaseSequenceList
	
	var idx = seq_list.steps.find(step)
	if idx >= 0 and idx < seq_list.steps.size() - 1:
		_push_undo_snapshot("Reordenar fase")
		seq_list.steps.remove_at(idx)
		seq_list.steps.insert(idx + 1, step)
		file_manager.save_sequence(parent_file, seq_list)
		_load_all_sequences()
		_reselect_item(parent_file, step)

func _reselect_item(parent_file: String, step: PhaseSequenceStep) -> void:
	for c in _root.get_children():
		var m = c.get_metadata(0)
		if m and m.type == "sequence" and m.file == parent_file:
			for p in c.get_children():
				var pm = p.get_metadata(0)
				if pm and pm.type == "phase" and pm.step == step:
					p.select(0)
					return

func _on_btn_salvar_tudo_pressed() -> void:
	_flush_active_phase_editor()
	if not _selected_item: return
	var seq_item = _selected_item if _selected_item.get_metadata(0).type == "sequence" else _selected_item.get_parent()
	var seq_file: String = seq_item.get_metadata(0).file
	file_manager.save_sequence(seq_file, seq_item.get_metadata(0).data)
	_update_sequence_achievements_ui(seq_file)
	_set_status("Sequência salva: " + seq_file)

func _on_file_name_changed(new_text: String) -> void:
	_flush_active_phase_editor()
	if _is_updating_ui: return
	var sel = tree.get_selected()
	if not sel or sel.get_metadata(0).type != "sequence": return
	
	var old_file = sel.get_metadata(0).file
	var new_file = new_text.strip_edges()
	if new_file == "" or not new_file.is_valid_filename(): return
	if not new_file.ends_with(".tres"): new_file += ".tres"
	
	if old_file == new_file: return
	
	_push_undo_snapshot("Renomear sequência")
	if file_manager.rename_sequence(old_file, new_file):
		sel.set_icon(0, UiIcons.get_icon("folder"))
		sel.set_text(0, new_text.replace(".tres", ""))
		var meta = sel.get_metadata(0)
		meta.file = new_file
		sel.set_metadata(0, meta)
		
		for c in sel.get_children():
			var child_meta = c.get_metadata(0)
			child_meta.parent_file = new_file
			c.set_metadata(0, child_meta)
		_refresh_principal_ui()

func _on_phase_type_button_pressed(kind: PhaseSequenceStep.Kind) -> void:
	if _is_updating_ui: return
	var sel = tree.get_selected()
	if not sel or sel.get_metadata(0).type != "phase": return
	
	_push_undo_snapshot("Trocar tipo da fase")
	var step: PhaseSequenceStep = sel.get_metadata(0).step
	var old_kind = step.kind
	
	var old_def := _get_default_tutorial(old_kind)
	if step.custom_tutorial_title == old_def["title"] and step.custom_tutorial_text == old_def["body"]:
		step.custom_tutorial_title = ""
		step.custom_tutorial_text = ""
		
	step.kind = kind
	if step.kind == PhaseSequenceStep.Kind.MOCHILA and not step.config_mochila:
		step.config_mochila = ConfigGenerator.generate_knapsack_config()
	elif step.kind == PhaseSequenceStep.Kind.BINARIO and not step.config_binario:
		step.config_binario = ConfigGenerator.generate_binary_config()
	elif step.kind == PhaseSequenceStep.Kind.TYPE_BOX and not step.config_type_box:
		step.config_type_box = ConfigGenerator.generate_type_box_config()
	elif step.kind == PhaseSequenceStep.Kind.RAW_MOCHILA and not step.config_raw_mochila:
		step.config_raw_mochila = ConfigGenerator.generate_raw_knapsack_config()
	elif step.kind == PhaseSequenceStep.Kind.CONVERSAO and not step.config_conversao:
		step.config_conversao = ConfigGenerator.generate_conversion_config()
	step.sanitize_configs_for_kind()

	var idx = sel.get_index() + 1
	# Aplica o tutorial padrão do novo tipo antes de atualizar o rótulo.
	var new_def := _get_default_tutorial(kind)
	if step.custom_tutorial_title.strip_edges() == "":
		step.custom_tutorial_title = new_def["title"]
		step.custom_tutorial_text = new_def["body"]
	sel.set_text(0, _phase_tree_label(step, idx))
	
	var parent_file = sel.get_metadata(0).parent_file
	file_manager.save_sequence(parent_file, file_manager.sequences[parent_file])
	_update_sequence_achievements_ui(parent_file)
	
	_active_phase_parent_file = parent_file
	_active_phase_step = step
	_is_updating_ui = true
	_show_phase_editor(step)
	_is_updating_ui = false

func _on_param_changed(_value: float) -> void:
	_trigger_ui_save()

func _on_slot_bytes_selected(_index: int) -> void:
	if _is_updating_ui:
		return
	_push_undo_snapshot("Alterar tamanho de slot")
	var prev_suppress := _suppress_undo_push
	_suppress_undo_push = true
	_truncate_oversized_items()
	_trigger_ui_save()
	_suppress_undo_push = prev_suppress
	_refresh_selected_phase_label()

func _truncate_oversized_items() -> void:
	if _active_phase_step == null: return
	var opt_slot: OptionButton = ui_elements.get("opt_slot_bytes")
	if not opt_slot: return
	var new_slot_bytes = MemoryLayout.normalize_slot_bytes(opt_slot.get_selected_id())
	
	if _active_phase_step.kind == PhaseSequenceStep.Kind.MOCHILA or _active_phase_step.kind == PhaseSequenceStep.Kind.RAW_MOCHILA:
		var pool_slots = 999
		var bp_slots = 999
		if ui_elements.has("spin_slots_p") and ui_elements.spin_slots_p:
			pool_slots = int(ui_elements.spin_slots_p.value)
		if ui_elements.has("spin_slots_m") and ui_elements.spin_slots_m:
			bp_slots = int(ui_elements.spin_slots_m.value)
			
		_truncate_line_edit(line_edit_csv, pool_slots, new_slot_bytes)
		if ui_elements.has("line_edit_star3_solution") and ui_elements.line_edit_star3_solution:
			_truncate_line_edit(ui_elements.line_edit_star3_solution, bp_slots, new_slot_bytes)

func _truncate_line_edit(le: LineEdit, max_slots: int, slot_bytes: int) -> void:
	if not le: return
	var current_text = le.text.strip_edges()
	if current_text == "": return
	
	var items = current_text.split(",")
	var valid_items = []
	var used_slots = 0
	
	for it in items:
		var s = it.strip_edges()
		if s == "": continue
		var it_bytes := _csv_entry_bytes(s)
		var needed = MemoryLayout.slots_occupied(it_bytes, slot_bytes)
		if used_slots + needed <= max_slots:
			used_slots += needed
			valid_items.append(s)
			
	le.text = ", ".join(valid_items)

func _on_text_param_changed(_new_text: String) -> void:
	_push_undo_snapshot("Editar texto da fase", "text:" + _active_phase_parent_file + ":" + str(_active_phase_step))
	var prev_suppress := _suppress_undo_push
	_suppress_undo_push = true
	_trigger_ui_save()
	_suppress_undo_push = prev_suppress

func _on_tutorial_text_changed() -> void:
	_push_undo_snapshot("Editar tutorial da fase", "tut:" + _active_phase_parent_file + ":" + str(_active_phase_step))
	var prev_suppress := _suppress_undo_push
	_suppress_undo_push = true
	_trigger_ui_save()
	_suppress_undo_push = prev_suppress

func _on_bool_param_changed(_toggled: bool) -> void:
	_trigger_ui_save()

func _on_binary_param_changed(_value: float) -> void:
	_trigger_ui_save()

func _on_csv_focus_exited() -> void:
	_trigger_ui_save()

func _on_check_custom_tutorial_toggled(toggled_on: bool) -> void:
	custom_tutorial_container.visible = toggled_on
	_trigger_ui_save()

func _on_btn_add_pool_pressed() -> void:
	_append_orb_to_line_edit(line_edit_csv)

func _on_btn_add_solution_pressed() -> void:
	_append_orb_to_line_edit(ui_elements["line_edit_star3_solution"])

## IDs do OptionButtonType: 0 INT, 1 FLOAT, 2 DOUBLE, 3 SHORT, 4 RAW, 5 FP8, 6 FP16.
func _orb_type_suffix(type_id: int) -> String:
	match type_id:
		1: return "_f"
		2: return "_d"
		3: return "_s"
		4: return "_r"
		5: return "_fp8"
		6: return "_fp16"
		_: return "_i"


func _orb_type_bytes(type_id: int) -> int:
	match type_id:
		2: return 8
		3, 6: return 2
		4, 5: return 1
		_: return 4


func _csv_entry_bytes(entry: String) -> int:
	var s := entry.strip_edges()
	if s.is_empty():
		return 4
	if s.ends_with("_fp16") or s.ends_with("_h"):
		return 2
	if s.ends_with("_fp8") or s.ends_with("_q"):
		return 1
	if s.ends_with("_d"):
		return 8
	if s.ends_with("_s"):
		return 2
	if s.ends_with("_r") or s == "raw":
		return 1
	if s.ends_with("_f") or s.ends_with("_i") or s.ends_with("_b"):
		return 4
	return 1


func _append_orb_to_line_edit(le: LineEdit) -> void:
	if not le: return
	var is_raw_phase: bool = (_active_phase_step != null and (_active_phase_step.kind == PhaseSequenceStep.Kind.TYPE_BOX or _active_phase_step.kind == PhaseSequenceStep.Kind.RAW_MOCHILA))
	var t = 4 if is_raw_phase else option_button_type.get_selected_id()
	
	if not _can_add_orb(le, t):
		return

	_push_undo_snapshot("Adicionar orbe")
	var prev_suppress := _suppress_undo_push
	_suppress_undo_push = true

	var val = line_edit_value.text.strip_edges()
	if val.is_empty():
		val = "0"

	var suffix := _orb_type_suffix(t)
	var orb_str := ""

	if is_raw_phase:
		orb_str = val
	elif t == 4:
		orb_str = val + "_r"
	else:
		orb_str = val + suffix

	# Habilitar ferramentas correspondentes se disponíveis (apenas quando não for fase raw/oculta)
	if not is_raw_phase:
		if t == 1 and ui_elements.has("check_float") and ui_elements.check_float and ui_elements.check_float.visible:
			ui_elements.check_float.button_pressed = true
		elif t == 2 and ui_elements.has("check_double") and ui_elements.check_double and ui_elements.check_double.visible:
			ui_elements.check_double.button_pressed = true
		elif t == 3 and ui_elements.has("check_short") and ui_elements.check_short and ui_elements.check_short.visible:
			ui_elements.check_short.button_pressed = true
		elif t == 5 and ui_elements.has("check_fp8") and ui_elements.check_fp8 and ui_elements.check_fp8.visible:
			ui_elements.check_fp8.button_pressed = true
		elif t == 6 and ui_elements.has("check_fp16") and ui_elements.check_fp16 and ui_elements.check_fp16.visible:
			ui_elements.check_fp16.button_pressed = true
		
	print("[DEBUG] SequenceEditor: Adicionando novo orbe. Valor digitado: '%s', Tipo ID: %d. String gerada: '%s'" % [val, t, orb_str])
		
	var current = le.text.strip_edges()
	if current.is_empty():
		le.text = orb_str
	else:
		if current.ends_with(","):
			le.text = current + " " + orb_str
		else:
			le.text = current + ", " + orb_str
	
	_trigger_ui_save()
	_suppress_undo_push = prev_suppress
	_update_preview_grids()

func _can_add_orb(le: LineEdit, type_id: int) -> bool:
	if _active_phase_step == null: return true
	var is_raw_phase: bool = (_active_phase_step.kind == PhaseSequenceStep.Kind.TYPE_BOX or _active_phase_step.kind == PhaseSequenceStep.Kind.RAW_MOCHILA)
	if is_raw_phase:
		type_id = 4
	
	var slot_bytes = 4
	var max_slots = 999
	
	if _active_phase_step.kind == PhaseSequenceStep.Kind.MOCHILA and _active_phase_step.config_mochila:
		slot_bytes = _active_phase_step.config_mochila.slot_bytes
		if le == line_edit_csv:
			max_slots = _active_phase_step.config_mochila.pool_slot_count
		else:
			max_slots = _active_phase_step.config_mochila.backpack_slot_count
	elif _active_phase_step.kind == PhaseSequenceStep.Kind.RAW_MOCHILA and _active_phase_step.config_raw_mochila:
		slot_bytes = _active_phase_step.config_raw_mochila.slot_bytes
		if le == line_edit_csv:
			max_slots = _active_phase_step.config_raw_mochila.pool_slot_count
		else:
			max_slots = _active_phase_step.config_raw_mochila.backpack_slot_count
	elif _active_phase_step.kind == PhaseSequenceStep.Kind.TYPE_BOX and _active_phase_step.config_type_box:
		slot_bytes = _active_phase_step.config_type_box.slot_bytes
		if le == line_edit_csv:
			max_slots = 64
		else:
			max_slots = _active_phase_step.config_type_box.get_total_backpack_slots()
	else:
		return true
		
	var new_orb_bytes := _orb_type_bytes(type_id)
	var needed_slots = MemoryLayout.slots_occupied(new_orb_bytes, slot_bytes)
	
	var current_text = le.text.strip_edges()
	var used_slots = 0
	if current_text != "":
		var items = current_text.split(",")
		for it in items:
			var s = it.strip_edges()
			if s == "": continue
			used_slots += MemoryLayout.slots_occupied(_csv_entry_bytes(s), slot_bytes)
			
	if used_slots + needed_slots > max_slots:
		_show_dialog("Sem espaço!", "Não há slots suficientes para adicionar este orbe.\nSlots necessários: %d\nSlots disponíveis: %d" % [needed_slots, maxi(0, max_slots - used_slots)])
		return false
		
	return true

func _update_preview_grids() -> void:
	if _active_phase_step == null or preview_content == null:
		return

	# Remove filhos imediatamente para não acumular grids antigos no mesmo frame.
	for c in preview_content.get_children():
		preview_content.remove_child(c)
		c.queue_free()

	preview_mochila = preload("res://Inventory/InventoryGrid.tscn").instantiate()
	preview_mochila.custom_minimum_size = Vector2(0, 200)
	preview_bancada = preload("res://Inventory/InventoryGrid.tscn").instantiate()
	preview_bancada.custom_minimum_size = Vector2(0, 200)

	var empty_items: Array[String] = []
	var cap_bytes := 8
	var mochila_items: Array[String] = empty_items.duplicate()
	var bancada_items: Array[String] = empty_items.duplicate()
	var lbl_mochila_text := "Pré-visualização: Mochila"
	var lbl_bancada_text := "Pré-visualização: Bancada"

	if _active_phase_step.kind == PhaseSequenceStep.Kind.MOCHILA and _active_phase_step.config_mochila:
		var cfg = _active_phase_step.config_mochila
		cap_bytes = cfg.capacity_bytes
		preview_mochila.capacity_bytes = cap_bytes
		preview_mochila.slot_bytes = cfg.slot_bytes
		preview_mochila.number_of_slots = cfg.backpack_slot_count
		preview_mochila.grid_columns = cfg.grid_columns
		# Solução ideal (estrela 3) na mochila; itens iniciais / pool na bancada.
		mochila_items = _parse_csv_to_array(str(cfg.star3_best_solution_csv))
		bancada_items = _parse_csv_to_array(str(cfg.initial_backpack_csv))
		if bancada_items.is_empty() and cfg.random_pool != null:
			for id in cfg.random_pool:
				bancada_items.append(str(id))
		preview_bancada.capacity_bytes = 999
		preview_bancada.slot_bytes = cfg.slot_bytes
		preview_bancada.number_of_slots = maxi(maxi(cfg.pool_slot_count, bancada_items.size()), 24 if MemoryLayout.normalize_slot_bytes(cfg.slot_bytes) == MemoryLayout.BYTE_SLOT else 18)
		preview_bancada.grid_columns = 8 if MemoryLayout.normalize_slot_bytes(cfg.slot_bytes) == MemoryLayout.BYTE_SLOT else maxi(cfg.pool_grid_columns, 6)
		lbl_mochila_text = "Pré-visualização: Mochila (Capacidade: %d bytes, slot %dB)" % [cap_bytes, MemoryLayout.normalize_slot_bytes(cfg.slot_bytes)]
		lbl_bancada_text = "Pré-visualização: Bancada / Itens iniciais"

	elif _active_phase_step.kind == PhaseSequenceStep.Kind.RAW_MOCHILA and _active_phase_step.config_raw_mochila:
		var rcfg = _active_phase_step.config_raw_mochila
		cap_bytes = rcfg.capacity_bytes
		preview_mochila.capacity_bytes = cap_bytes
		preview_mochila.slot_bytes = rcfg.slot_bytes
		preview_mochila.number_of_slots = rcfg.backpack_slot_count
		preview_mochila.grid_columns = rcfg.grid_columns
		mochila_items = _parse_csv_to_array(str(rcfg.star3_best_solution_csv))
		bancada_items = _raw_values_to_preview_ids(rcfg.initial_raw_values)
		preview_bancada.capacity_bytes = 999
		preview_bancada.slot_bytes = rcfg.slot_bytes
		preview_bancada.number_of_slots = maxi(maxi(rcfg.pool_slot_count, bancada_items.size()), 18)
		preview_bancada.grid_columns = maxi(rcfg.pool_grid_columns, 6)
		lbl_mochila_text = "Pré-visualização: Mochila RAW (Capacidade: %d bytes, slot %dB)" % [cap_bytes, MemoryLayout.normalize_slot_bytes(rcfg.slot_bytes)]
		lbl_bancada_text = "Pré-visualização: Pool RAW"

	elif _active_phase_step.kind == PhaseSequenceStep.Kind.TYPE_BOX and _active_phase_step.config_type_box:
		var tcfg = _active_phase_step.config_type_box
		var slots_per_row = tcfg.get_slots_per_row()
		var total_slots = tcfg.get_total_backpack_slots()
		preview_mochila.capacity_bytes = 9999
		preview_mochila.number_of_slots = total_slots
		preview_mochila.grid_columns = slots_per_row
		bancada_items = _raw_values_to_preview_ids(tcfg.initial_raw_values)
		preview_bancada.capacity_bytes = 999
		preview_bancada.number_of_slots = maxi(bancada_items.size(), 4)
		preview_bancada.grid_columns = mini(maxi(bancada_items.size(), 1), 6)
		lbl_mochila_text = "Pré-visualização: Mochila (%d linhas x %d slots)" % [tcfg.grid_rows, slots_per_row]
		lbl_bancada_text = "Pré-visualização: Valores RAW"

	else:
		preview_mochila.capacity_bytes = 8
		preview_mochila.number_of_slots = 8
		preview_mochila.grid_columns = 4
		preview_bancada.capacity_bytes = 999
		preview_bancada.number_of_slots = 8
		preview_bancada.grid_columns = 4

	preview_mochila.initial_items = mochila_items
	preview_bancada.initial_items = bancada_items

	var lbl_mochila := Label.new()
	lbl_mochila.text = lbl_mochila_text
	lbl_mochila.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_mochila.add_theme_font_size_override("font_size", 16)

	var lbl_bancada := Label.new()
	lbl_bancada.text = lbl_bancada_text
	lbl_bancada.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_bancada.add_theme_font_size_override("font_size", 16)

	preview_content.add_child(lbl_mochila)
	preview_content.add_child(preview_mochila)

	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(0, 10)
	preview_content.add_child(spacer)

	preview_content.add_child(lbl_bancada)
	preview_content.add_child(preview_bancada)

	# Reposiciona orbes (Double etc.) após o layout ter tamanho real.
	call_deferred("_refresh_preview_item_positions")


func _refresh_preview_item_positions() -> void:
	if preview_mochila and is_instance_valid(preview_mochila):
		if preview_mochila.has_method("refresh_item_positions"):
			preview_mochila.refresh_item_positions()
		_hook_item_clicks(preview_mochila, true)
	if preview_bancada and is_instance_valid(preview_bancada):
		if preview_bancada.has_method("refresh_item_positions"):
			preview_bancada.refresh_item_positions()
		_hook_item_clicks(preview_bancada, false)

func _hook_item_clicks(grid: Node, is_mochila: bool) -> void:
	if not is_instance_valid(grid) or not "slots_array" in grid: return
	for slot in grid.slots_array:
		if not slot.gui_input.is_connected(_on_preview_slot_gui_input):
			slot.gui_input.connect(_on_preview_slot_gui_input.bind(slot, is_mochila))
		if not slot.mouse_entered.is_connected(_on_preview_slot_mouse_entered):
			slot.mouse_entered.connect(_on_preview_slot_mouse_entered.bind(slot))
		if not slot.mouse_exited.is_connected(_on_preview_slot_mouse_exited):
			slot.mouse_exited.connect(_on_preview_slot_mouse_exited.bind(slot))

func _on_preview_slot_mouse_entered(slot: Node) -> void:
	if "items_stored" in slot and not slot.items_stored.is_empty():
		var item = slot.items_stored[0]
		if is_instance_valid(item):
			item.modulate = Color(1.0, 0.3, 0.3, 0.85) # Reddish to indicate deletion
			slot.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

func _on_preview_slot_mouse_exited(slot: Node) -> void:
	if "items_stored" in slot and not slot.items_stored.is_empty():
		var item = slot.items_stored[0]
		if is_instance_valid(item):
			item.modulate = Color.WHITE
	slot.mouse_default_cursor_shape = Control.CURSOR_ARROW

func _on_preview_slot_gui_input(event: InputEvent, slot: Node, is_mochila: bool) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if not "items_stored" in slot or slot.items_stored.is_empty(): return
		var item = slot.items_stored[0]
		if not is_instance_valid(item): return
		
		slot.accept_event()
		var le: LineEdit = null
		if is_mochila:
			if ui_elements.has("line_edit_star3_solution"):
				le = ui_elements["line_edit_star3_solution"]
		else:
			le = line_edit_csv
			
		if le:
			var txt = le.text.strip_edges()
			var parts_raw = txt.split(",", false)
			var parts = []
			for p in parts_raw:
				parts.append(p.strip_edges())
				
			var to_remove = str(item.get("item_ID"))
			var idx_to_remove = -1
			for i in range(parts.size()):
				var p = parts[i]
				var temp_item = preload("res://Inventory/Items/Item.tscn").instantiate()
				ItemData.load_item(temp_item, p)
				var temp_id = str(temp_item.get("item_ID"))
				temp_item.free()
				
				if temp_id == to_remove or p == to_remove or to_remove.begins_with(p + "_") or p.begins_with(to_remove + "_"):
					idx_to_remove = i
					break
			
			if idx_to_remove != -1:
				_push_undo_snapshot("Remover orbe")
				var prev_suppress := _suppress_undo_push
				_suppress_undo_push = true
				parts.remove_at(idx_to_remove)
				le.text = ",".join(PackedStringArray(parts))
				_trigger_ui_save()
				_suppress_undo_push = prev_suppress
				_update_preview_grids()
			elif not is_mochila and ui_elements.has("spin_rnd_pool") and ui_elements.spin_rnd_pool.value > 0:
				_push_undo_snapshot("Remover orbe")
				var prev_suppress2 := _suppress_undo_push
				_suppress_undo_push = true
				var current_bancada: Array[String] = []
				var pool_grid = preview_bancada.grid_container
				for s in pool_grid.get_children():
					if s.is_in_group("slot") and s.items_stored.size() > 0:
						var stored = s.items_stored[0]
						if is_instance_valid(stored) and stored != item:
							var id = str(stored.get("item_ID"))
							var mapped_id = id
							if id.begins_with("item_number_"):
								var val_str = id.trim_prefix("item_number_")
								mapped_id = val_str + "_f" if "." in val_str else val_str + "_i"
							elif id.begins_with("item_operator_"):
								mapped_id = id.trim_prefix("item_operator_")
							current_bancada.append(mapped_id)
				
				le.text = ",".join(PackedStringArray(current_bancada))
				ui_elements.spin_rnd_pool.value = 0
				_trigger_ui_save()
				_suppress_undo_push = prev_suppress2
				_update_preview_grids()


func _raw_values_to_preview_ids(values: PackedStringArray) -> Array[String]:
	var out: Array[String] = []
	for v in values:
		var s := str(v).strip_edges()
		if s.is_empty():
			continue
		if s.ends_with("_r") or s.ends_with("_i") or s.ends_with("_f") or s.ends_with("_d") \
				or s.ends_with("_s") or s.ends_with("_fp8") or s.ends_with("_fp16") \
				or s.ends_with("_q") or s.ends_with("_h"):
			out.append(s)
		else:
			out.append(s + "_r")
	return out


func _parse_csv_to_array(csv: String) -> Array[String]:
	var arr: Array[String] = []
	if csv == null or str(csv).strip_edges().is_empty():
		return arr
	for p in str(csv).split(","):
		var s := p.strip_edges()
		if not s.is_empty():
			arr.append(s)
	return arr


func _trigger_ui_save() -> void:
	if _is_updating_ui or _active_phase_step == null: return
	_push_undo_snapshot("Alterar configuração da fase")
	_apply_ui_to_step(_active_phase_step)
	if _active_phase_parent_file != "":
		file_manager.save_sequence(_active_phase_parent_file, file_manager.sequences[_active_phase_parent_file])
		_update_sequence_achievements_ui(_active_phase_parent_file)
	_refresh_selected_phase_label()
	_show_phase_editor(_active_phase_step)


func _capture_editor_snapshot(action_label: String) -> Dictionary:
	var seq_copies: Dictionary = {}
	for f in file_manager.sequences.keys():
		var seq_obj := file_manager.sequences[f] as PhaseSequenceList
		if seq_obj != null:
			seq_copies[f] = seq_obj.duplicate(true)

	var sel_file := ""
	var sel_phase_idx := -1
	var sel := tree.get_selected()
	if sel != null:
		var meta = sel.get_metadata(0)
		if meta is Dictionary:
			if meta.get("type", "") == "phase":
				sel_file = str(meta.get("parent_file", ""))
				sel_phase_idx = sel.get_index()
			elif meta.get("type", "") == "sequence":
				sel_file = str(meta.get("file", ""))

	return {
		"label": action_label,
		"sequences": seq_copies,
		"selected_file": sel_file,
		"selected_phase_idx": sel_phase_idx,
		"active_play_file": file_manager.get_active_play_sequence_file(),
	}


func _push_undo_snapshot(action_label: String, debounce_key: String = "") -> void:
	if _is_updating_ui or _is_restoring_undo or _suppress_undo_push:
		return
	if debounce_key != "":
		var now_ms := Time.get_ticks_msec()
		if debounce_key == _last_text_undo_key and (now_ms - _last_text_undo_ms) < 1200:
			return
		_last_text_undo_key = debounce_key
		_last_text_undo_ms = now_ms
	else:
		_last_text_undo_key = ""

	_undo_stack.append(_capture_editor_snapshot(action_label))
	if _undo_stack.size() > MAX_UNDO_STEPS:
		_undo_stack.pop_front()
	_update_undo_button_state()


func _update_undo_button_state() -> void:
	if btn_desfazer == null:
		return
	if _undo_stack.is_empty():
		btn_desfazer.disabled = true
		btn_desfazer.tooltip_text = "Nada para desfazer (Ctrl+Z)"
	else:
		var top_lbl := str(_undo_stack[_undo_stack.size() - 1].get("label", "última alteração"))
		btn_desfazer.disabled = false
		btn_desfazer.tooltip_text = "Desfazer: %s (Ctrl+Z)" % top_lbl


func _rebuild_tree_from_manager() -> void:
	for c in _root.get_children():
		c.free()
	var keys := file_manager.get_ordered_sequence_names()
	for file_name in keys:
		_add_sequence_to_tree(file_name, file_manager.sequences[file_name])


func _reselect_by_file_and_index(target_file: String, phase_idx: int) -> void:
	if target_file.is_empty():
		_show_empty()
		return
	for c in _root.get_children():
		var m = c.get_metadata(0)
		if m and m.type == "sequence" and m.file == target_file:
			if phase_idx >= 0 and phase_idx < c.get_child_count():
				var p_item: TreeItem = c.get_child(phase_idx)
				p_item.select(0)
				_selected_item = p_item
				_active_phase_parent_file = target_file
				_active_phase_step = p_item.get_metadata(0).step
				_show_phase_editor(_active_phase_step)
			else:
				c.select(0)
				_selected_item = c
				_active_phase_step = null
				_active_phase_parent_file = ""
				_show_sequence_editor(target_file)
			return
	_show_empty()


func _restore_sequences_from_snapshot(snap: Dictionary) -> void:
	_is_restoring_undo = true
	_is_updating_ui = true
	_active_phase_step = null
	_active_phase_parent_file = ""

	var snap_seqs: Dictionary = snap.get("sequences", {})
	var existing_files: Array = file_manager.sequences.keys().duplicate()
	for f in existing_files:
		if not snap_seqs.has(f):
			file_manager.delete_sequence(f)

	for f in snap_seqs.keys():
		var seq_copy := (snap_seqs[f] as PhaseSequenceList).duplicate(true) as PhaseSequenceList
		if seq_copy != null:
			file_manager.sequences[f] = seq_copy
			file_manager.save_sequence(f, seq_copy)

	if snap.has("active_play_file"):
		var prev_active := str(snap.get("active_play_file", ""))
		if not prev_active.is_empty():
			file_manager.set_active_play_sequence_file(prev_active)

	_rebuild_tree_from_manager()
	_reselect_by_file_and_index(str(snap.get("selected_file", "")), int(snap.get("selected_phase_idx", -1)))
	_refresh_principal_ui()

	_is_updating_ui = false
	_is_restoring_undo = false
	_last_text_undo_key = ""
	_update_undo_button_state()
	_set_status("Desfeito: " + str(snap.get("label", "última alteração")))


func _on_btn_desfazer_pressed() -> void:
	if _undo_stack.is_empty():
		return
	var snap: Dictionary = _undo_stack.pop_back()
	_restore_sequences_from_snapshot(snap)


func _on_btn_refazer_seq_inicial_pressed() -> void:
	var prev_suppress := _suppress_undo_push
	_suppress_undo_push = true
	_flush_active_phase_editor()
	_suppress_undo_push = prev_suppress

	_push_undo_snapshot("Refazer Sequência Inicial")

	_is_updating_ui = true
	_active_phase_step = null
	_active_phase_parent_file = ""
	file_manager.restore_base_sequence()
	_rebuild_tree_from_manager()
	_reselect_by_file_and_index(SequenceFileManager.DEFAULT_PLAY_SEQUENCE_FILE, -1)
	_is_updating_ui = false
	_refresh_principal_ui()
	_set_status("Sequência inicial restaurada (14 fases originais).")


func _on_btn_definir_principal_pressed() -> void:
	_flush_active_phase_editor()
	var sel_file := _get_selected_sequence_file()
	var sel_phase_idx := -1
	if _selected_item != null:
		var sel_meta = _selected_item.get_metadata(0)
		if sel_meta is Dictionary and sel_meta.get("type", "") == "phase":
			sel_phase_idx = _selected_item.get_index()
	if sel_file.is_empty() or not file_manager.sequences.has(sel_file):
		_show_dialog("Sequência Principal", "Selecione uma sequência (ou uma fase dela) à esquerda.")
		return
	var seq_list: PhaseSequenceList = file_manager.sequences.get(sel_file) as PhaseSequenceList
	if seq_list == null or seq_list.steps.is_empty():
		_show_dialog("Sequência Principal", "Adicione pelo menos uma fase antes de definir esta sequência como principal.")
		return
	if sel_file == file_manager.get_active_play_sequence_file():
		_refresh_principal_ui()
		return
	_push_undo_snapshot("Definir sequência principal")
	if not file_manager.set_active_play_sequence_file(sel_file):
		_show_dialog("Sequência Principal", "Não foi possível salvar '%s' como sequência principal." % sel_file)
		return
	_is_updating_ui = true
	_rebuild_tree_from_manager()
	_reselect_by_file_and_index(sel_file, sel_phase_idx)
	_is_updating_ui = false
	_refresh_principal_ui()
	var display_name := sel_file.replace(".tres", "")
	_set_status("Sequência principal definida: " + display_name)
	_show_dialog("Sequência Principal", "'%s' agora é a sequência principal.\n\nAo clicar em «Começar» no menu, ela será iniciada." % display_name)

func _show_dialog(title: String, text: String) -> void:
	# AcceptDialog como filho do editor ficava limitado ao painel esquerdo (~250px) e cortava o texto.
	TutorialOverlay.open(self, "seq_editor_help", title, text, false)

func _on_help_geral_pressed() -> void:
	_show_dialog(
		"Explorador de Sequências",
		"Uma 'Sequência' é um conjunto de fases na ordem.\n\n"
		+ "Compartilhar:\n"
		+ "• CSV — copia/cola texto (Ctrl+V)\n"
		+ "• QR — gera imagem escaneável; no outro PC use «Importar QR» e cole o texto COB1:... lido pelo celular"
	)

func _on_help_mochila_pressed() -> void:
	_show_dialog("Mochila e Bancada", "- Capacidade: Quantos bytes a mochila suporta.\n- Slots: Quantos quadrados visíveis existem para soltar itens.\n- Tamanho do slot: 4 bytes (uma palavra — int cabe em 1 slot, short na metade) ou 1 byte (célula, como a fase binária — int ocupa 4 slots, short ocupa 2).\n- Bancada (Pool): A área onde os itens ficam disponíveis para escolha.")

func _on_help_valores_pressed() -> void:
	_show_dialog("Valores e Tipos", "- Int Mín/Máx: faixa de ints aleatórios.\n- Itens iniciais: 1_i, 3.14_f, 2.5_d (vírgulas entre itens).\n- Exportar/Importar CSV usa | entre itens (ex: 1_i|2_i|3_i) e preserva o pool real (IDs), não só a quantidade.\n- Tipos aleatórios extra: lista de IDs na bancada / para spawn.")
func _on_btn_jogar_pressed() -> void:
	_flush_active_phase_editor()
	var sel = tree.get_selected()
	if not sel:
		_show_dialog("Jogar sequência", "Selecione uma sequência (ou uma fase dela) à esquerda para jogar.")
		return
	var seq_item = sel if sel.get_metadata(0).type == "sequence" else sel.get_parent()
	if seq_item == null:
		_show_dialog("Jogar sequência", "Não foi possível identificar a sequência selecionada.")
		return
	var file_name: String = seq_item.get_metadata(0).file
	var seq_list: PhaseSequenceList = file_manager.sequences.get(file_name, seq_item.get_metadata(0).data)
	if seq_list == null:
		_show_dialog("Jogar sequência", "Sequência não encontrada: %s" % file_name)
		return

	var steps = seq_list.to_runtime_array()
	if steps.is_empty():
		_show_dialog("Jogar sequência", "Esta sequência está vazia. Adicione pelo menos uma fase.")
		return

	file_manager.save_sequence(file_name, seq_list)
	PhaseRunner.begin_with_steps(steps)
	if not PhaseRunner.is_sequence_active():
		_show_dialog(
			"Jogar sequência",
			"A sequência não tem fases jogáveis.\n(Binário/Conversão podem estar desabilitados.)"
		)

func _on_btn_voltar_pressed() -> void:
	get_tree().change_scene_to_file("res://Inventory/fases/main_menu.tscn")


func _get_selected_sequence_list() -> PhaseSequenceList:
	var sel = tree.get_selected()
	if not sel:
		return null
	var seq_item = sel if sel.get_metadata(0).type == "sequence" else sel.get_parent()
	if seq_item == null:
		return null
	return seq_item.get_metadata(0).data as PhaseSequenceList


func _build_sequence_csv(seq_list: PhaseSequenceList) -> String:
	# Colunas 0–21: formato legado. 22+: extensão (pool real + flags da fase).
	var csv_str = "KIND,CAPACITY,SLOTS_M,SLOTS_P,COLS,MIN,MAX,CSV_ITEMS,RND_POOL,FLOAT,DOUBLE,SHORT,BOOL,FP8,FP16,CALC,FP_CUST,FP8_E,FP8_M,FP16_E,FP16_M,SLOT_BYTES,FIXED_POOL,WIN_MODE,REQ_VALUES,STAR2,STAR3,MIN_RND_BYTES,ALLOW_FLOAT,INSPECTOR,CALC_USES\n"
	for step in seq_list.steps:
		if step.kind == PhaseSequenceStep.Kind.MOCHILA:
			var c = step.config_mochila
			if not c:
				c = PhaseConfig.new()
			var items_field := SequenceCsvCodec.items_field_from_backpack_csv(c.initial_backpack_csv)
			# RND_POOL: IDs reais (|). Legado era só a quantidade.
			var rnd_field := SequenceCsvCodec.items_field_from_packed(c.random_pool)
			if rnd_field.is_empty() and c.random_pool.size() > 0:
				rnd_field = str(c.random_pool.size())
			csv_str += "M,%d,%d,%d,%d,%d,%d,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%d,%d,%d,%d,%d,%s,%d,%s,%d,%s,%d,%s,%s,%d\n" % [
				c.capacity_bytes, c.backpack_slot_count, c.pool_slot_count, c.pool_grid_columns,
				c.spawn_int_min, c.spawn_int_max,
				SequenceCsvCodec.escape_field(items_field),
				SequenceCsvCodec.escape_field(rnd_field),
				str(c.use_converter), str(c.allow_double), str(c.allow_short), "false",
				str(c.allow_fp8), str(c.allow_fp16), str(c.allow_calc), str(c.allow_fp_customization),
				c.fp8_exp_bits, c.fp8_mant_bits, c.fp16_exp_bits, c.fp16_mant_bits,
				MemoryLayout.normalize_slot_bytes(c.slot_bytes),
				str(c.fixed_pool_only), int(c.win_mode),
				SequenceCsvCodec.escape_field(SequenceCsvCodec.items_field_from_backpack_csv(c.required_values_csv)),
				c.star2_max_moves,
				SequenceCsvCodec.escape_field(SequenceCsvCodec.items_field_from_backpack_csv(c.star3_best_solution_csv)),
				c.min_bytes_random_pool, str(c.allow_float), str(c.allow_inspector), c.calc_max_uses
			]
		elif step.kind == PhaseSequenceStep.Kind.TYPE_BOX:
			var tc: TypeBoxPhaseConfig = step.config_type_box
			if not tc:
				tc = TypeBoxPhaseConfig.new()
			var raw_field: String = SequenceCsvCodec.ITEMS_SEP.join(tc.initial_raw_values)
			var type_slots_field: String = "%d|%d|%d|%d|%d|%d" % [
				tc.slots_int, tc.slots_float, tc.slots_short,
				tc.slots_double, tc.slots_fp8, tc.slots_fp16
			]
			var expected_field: String = SequenceCsvCodec.ITEMS_SEP.join(tc.expected_solution_types)
			if expected_field.is_empty() and not tc.star3_best_solution_csv.strip_edges().is_empty():
				expected_field = SequenceCsvCodec.items_field_from_backpack_csv(tc.star3_best_solution_csv)
			csv_str += "T,%d,%d,0,0,0,0,%s,%d,%s,%s,%s,%s,%s,%s,false,false,%d,%d,%d,%d,%d,%s,0,%s,%d,%s,0,%s,false,0\n" % [
				tc.capacity_bytes, tc.box_slot_count,
				SequenceCsvCodec.escape_field(raw_field),
				1 if tc.randomize_values else 0,
				str(tc.allow_float), str(tc.allow_double), str(tc.allow_short), "false",
				str(tc.allow_fp8), str(tc.allow_fp16),
				tc.fp8_exp_bits, tc.fp8_mant_bits, tc.fp16_exp_bits, tc.fp16_mant_bits,
				MemoryLayout.normalize_slot_bytes(tc.slot_bytes),
				str(tc.use_byte_limit),
				SequenceCsvCodec.escape_field(type_slots_field),
				tc.star2_max_moves,
				SequenceCsvCodec.escape_field(expected_field),
				str(tc.allow_float)
			]
		elif step.kind == PhaseSequenceStep.Kind.RAW_MOCHILA:
			var rc: RawKnapsackPhaseConfig = step.config_raw_mochila
			if not rc:
				rc = RawKnapsackPhaseConfig.new()
			var raw_field2: String = SequenceCsvCodec.ITEMS_SEP.join(rc.initial_raw_values)
			csv_str += "R,%d,%d,%d,%d,0,0,%s,%d,%s,%s,%s,%s,%s,%s,false,false,%d,%d,%d,%d,%d,false,0,,%d,%s,0,%s,false,0\n" % [
				rc.capacity_bytes, rc.backpack_slot_count, rc.pool_slot_count, rc.pool_grid_columns,
				SequenceCsvCodec.escape_field(raw_field2),
				1 if rc.randomize_values else 0,
				str(rc.allow_float), str(rc.allow_double), str(rc.allow_short), "false",
				str(rc.allow_fp8), str(rc.allow_fp16),
				rc.fp8_exp_bits, rc.fp8_mant_bits, rc.fp16_exp_bits, rc.fp16_mant_bits,
				MemoryLayout.normalize_slot_bytes(rc.slot_bytes),
				rc.star2_max_moves,
				SequenceCsvCodec.escape_field(SequenceCsvCodec.items_field_from_backpack_csv(rc.star3_best_solution_csv)),
				str(rc.allow_float)
			]
		elif step.kind == PhaseSequenceStep.Kind.CONVERSAO and PhaseSequenceStep.conversion_phases_enabled():
			var cc: ConversionPhaseConfig = step.config_conversao
			if not cc:
				cc = ConfigGenerator.generate_conversion_config()
			var chal_parts: PackedStringArray = PackedStringArray()
			for v in cc.challenge_decimals:
				chal_parts.append(str(int(v)))
			var chal := SequenceCsvCodec.ITEMS_SEP.join(chal_parts)
			csv_str += "C,%d,%d,0,0,0,0,%s,0,false,false,false,false,false,false,false,false,4,3,5,10\n" % [
				cc.num_bits, int(cc.advance_delay_seconds * 10.0),
				SequenceCsvCodec.escape_field(chal)
			]
		elif step.kind == PhaseSequenceStep.Kind.BINARIO and PhaseSequenceStep.binary_phases_enabled():
			var bc: BinaryPhaseConfig = step.config_binario
			if not bc:
				bc = ConfigGenerator.generate_binary_config()
			csv_str += "B,%d,%d,0,0,0,0,,0,false,false,false,false,false,false,false,false,4,3,5,10\n" % [
				bc.fixed_left_bit, bc.fixed_right_bit
			]
	return csv_str


static func _sanitize_csv_text(raw: String) -> String:
	var s := raw.replace("\r\n", "\n").replace("\r", "\n")
	s = s.replace(String.chr(0x2028), "\n").replace(String.chr(0x2029), "\n")
	for code in [0xFEFF, 0x200B, 0x200C, 0x200D, 0x200E, 0x200F, 0x2060, 0x00AD]:
		s = s.replace(String.chr(code), "")
	s = s.replace(String.chr(0x00A0), " ")
	s = s.replace(String.chr(0xFF0C), ",")
	return s


static func _sanitize_csv_line(line: String) -> String:
	var s := line.strip_edges()
	while not s.is_empty():
		var code := s.unicode_at(0)
		if code <= 32 or code == 127:
			s = s.substr(1)
		else:
			break
	while not s.is_empty():
		var last_idx := s.length() - 1
		var code := s.unicode_at(last_idx)
		if code <= 32 or code == 127:
			s = s.substr(0, last_idx)
		else:
			break
	return s.strip_edges()


static func _line_uses_semicolon_csv(clean_line: String) -> bool:
	return (clean_line.find(",") == -1 or clean_line.count(",") < 4) and clean_line.count(";") >= 7


static func _is_csv_header_line(clean_line: String) -> bool:
	if clean_line.is_empty():
		return false
	var candidate := clean_line.replace(";", ",") if _line_uses_semicolon_csv(clean_line) else clean_line
	var cols := SequenceCsvCodec.parse_csv_line(candidate)
	if cols.size() >= 2 and cols[0].strip_edges().to_upper() == "KIND":
		return true
	var upper := candidate.to_upper()
	return upper.begins_with("KIND,") or upper.find("KIND,CAPACITY") != -1


static func _is_csv_phase_row(clean_line: String, force_semicolon: bool = false) -> bool:
	if clean_line.is_empty():
		return false
	var candidate := clean_line.replace(";", ",") if (force_semicolon or _line_uses_semicolon_csv(clean_line)) else clean_line
	var cols := SequenceCsvCodec.parse_csv_line(candidate)
	if cols.size() < 8:
		return false
	var kind_tag := cols[0].strip_edges().to_upper()
	return kind_tag in ["M", "T", "R", "C", "B"]


static func _csv_debug_prefix(raw: String) -> String:
	var trimmed := _sanitize_csv_text(raw).strip_edges()
	if trimmed.is_empty():
		return "<vazio>"
	var preview := trimmed.substr(0, mini(12, trimmed.length())).replace("\n", "\\n")
	var codes: Array[String] = []
	var count := mini(5, raw.length())
	for i in range(count):
		codes.append("%04X" % raw.unicode_at(i))
	return "\"%s\" [%s]" % [preview, " ".join(codes)]


func _import_sequence_from_csv(csv_str: String) -> Dictionary:
	var normalized := _sanitize_csv_text(csv_str).strip_edges()
	var lines := normalized.split("\n")
	var header_idx := -1
	var use_semicolon := false
	for k in range(lines.size()):
		var candidate := _sanitize_csv_line(lines[k])
		if _is_csv_header_line(candidate):
			header_idx = k
			use_semicolon = _line_uses_semicolon_csv(candidate)
			break
	var start_idx := (header_idx + 1) if header_idx != -1 else 0
	var seq_list = PhaseSequenceList.new()
	for i in range(start_idx, lines.size()):
		var line := _sanitize_csv_line(lines[i])
		if line.is_empty() or _is_csv_header_line(line):
			continue
		if use_semicolon or _line_uses_semicolon_csv(line):
			line = line.replace(";", ",")
		var parts: PackedStringArray = SequenceCsvCodec.parse_csv_line(line)
		for j in range(parts.size()):
			parts[j] = parts[j].strip_edges()
		if parts.size() < 8:
			continue
		var step = PhaseSequenceStep.new()
		var kind_tag := parts[0].to_upper()
		if kind_tag == "M":
			step.kind = PhaseSequenceStep.Kind.MOCHILA
			var c = PhaseConfig.new()
			c.capacity_bytes = int(parts[1])
			c.backpack_slot_count = int(parts[2])
			c.pool_slot_count = int(parts[3])
			c.pool_grid_columns = int(parts[4])
			c.spawn_int_min = int(parts[5])
			c.spawn_int_max = int(parts[6])
			c.initial_backpack_csv = SequenceCsvCodec.backpack_csv_from_items_field(parts[7])
			# RND_POOL: lista real de IDs (novo) ou quantidade (legado → gera ints).
			if parts.size() > 8:
				var rnd_parsed: Dictionary = SequenceCsvCodec.parse_random_pool_field(parts[8])
				var rnd_ids: PackedStringArray = rnd_parsed.get("ids", PackedStringArray())
				var legacy_size: int = int(rnd_parsed.get("legacy_size", 0))
				if not rnd_ids.is_empty():
					c.random_pool = rnd_ids
				elif legacy_size > 0:
					c.random_pool = ConfigGenerator._random_int_items(legacy_size)
			if parts.size() > 9:
				c.use_converter = (parts[9].to_lower() == "true")
			if parts.size() > 10:
				c.allow_double = (parts[10].to_lower() == "true")
			if parts.size() > 11:
				c.allow_short = (parts[11].to_lower() == "true")
			# parts[12] = BOOL legado (ignorado)
			if parts.size() > 13:
				c.allow_fp8 = (parts[13].to_lower() == "true")
			if parts.size() > 14:
				c.allow_fp16 = (parts[14].to_lower() == "true")
			if parts.size() > 15:
				c.allow_calc = (parts[15].to_lower() == "true")
			if parts.size() >= 21:
				c.allow_fp_customization = (parts[16].to_lower() == "true")
				c.fp8_exp_bits = int(parts[17])
				c.fp8_mant_bits = int(parts[18])
				c.fp16_exp_bits = int(parts[19])
				c.fp16_mant_bits = int(parts[20])
			if parts.size() > 21:
				c.slot_bytes = MemoryLayout.normalize_slot_bytes(int(parts[21]))
			# Extensão (colunas 22+): fixed_pool, win_mode, required, stars, etc.
			if parts.size() > 22:
				c.fixed_pool_only = (parts[22].to_lower() == "true")
			if parts.size() > 23:
				c.win_mode = clampi(int(parts[23]), 0, 1)
			if parts.size() > 24:
				c.required_values_csv = SequenceCsvCodec.backpack_csv_from_items_field(parts[24])
			if parts.size() > 25:
				c.star2_max_moves = maxi(0, int(parts[25]))
			if parts.size() > 26:
				c.star3_best_solution_csv = SequenceCsvCodec.backpack_csv_from_items_field(parts[26])
			if parts.size() > 27:
				c.min_bytes_random_pool = maxi(0, int(parts[27]))
			if parts.size() > 28:
				c.allow_float = (parts[28].to_lower() == "true")
			elif c.use_converter:
				c.allow_float = true
			if parts.size() > 29:
				c.allow_inspector = (parts[29].to_lower() == "true")
			if parts.size() > 30:
				c.calc_max_uses = clampi(int(parts[30]), 0, 99)
			step.config_mochila = c
		elif kind_tag == "R":
			step.kind = PhaseSequenceStep.Kind.RAW_MOCHILA
			var rc := RawKnapsackPhaseConfig.new()
			rc.capacity_bytes = int(parts[1])
			rc.backpack_slot_count = int(parts[2])
			rc.pool_slot_count = int(parts[3])
			rc.pool_grid_columns = int(parts[4])
			var raw_vals2: PackedStringArray = PackedStringArray()
			var raw_field_r := SequenceCsvCodec.backpack_csv_from_items_field(parts[7])
			for p in raw_field_r.split(",", false):
				var s2 := p.strip_edges()
				if not s2.is_empty():
					raw_vals2.append(s2)
			rc.initial_raw_values = raw_vals2
			rc.randomize_values = (int(parts[8]) > 0) if parts.size() > 8 else false
			if parts.size() > 9:
				rc.allow_float = (parts[9].to_lower() == "true")
			if parts.size() > 10:
				rc.allow_double = (parts[10].to_lower() == "true")
			if parts.size() > 11:
				rc.allow_short = (parts[11].to_lower() == "true")
			if parts.size() > 13:
				rc.allow_fp8 = (parts[13].to_lower() == "true")
			if parts.size() > 14:
				rc.allow_fp16 = (parts[14].to_lower() == "true")
			if parts.size() >= 21:
				rc.fp8_exp_bits = int(parts[17])
				rc.fp8_mant_bits = int(parts[18])
				rc.fp16_exp_bits = int(parts[19])
				rc.fp16_mant_bits = int(parts[20])
			if parts.size() > 21:
				rc.slot_bytes = MemoryLayout.normalize_slot_bytes(int(parts[21]))
			if parts.size() > 25:
				rc.star2_max_moves = maxi(0, int(parts[25]))
			if parts.size() > 26:
				rc.star3_best_solution_csv = SequenceCsvCodec.backpack_csv_from_items_field(parts[26])
			rc.apply_constraints()
			step.config_raw_mochila = rc
		elif kind_tag == "T":
			step.kind = PhaseSequenceStep.Kind.TYPE_BOX
			var tbc: TypeBoxPhaseConfig = TypeBoxPhaseConfig.new()
			tbc.capacity_bytes = int(parts[1])
			tbc.box_slot_count = int(parts[2])
			var vals: PackedStringArray = PackedStringArray()
			var raw_field: String = SequenceCsvCodec.backpack_csv_from_items_field(parts[7])
			for p in raw_field.split(",", false):
				var s: String = str(p).strip_edges()
				if not s.is_empty():
					vals.append(s)
			tbc.initial_raw_values = vals
			tbc.randomize_values = (int(parts[8]) > 0) if parts.size() > 8 else false
			if parts.size() > 9:
				tbc.allow_float = (parts[9].to_lower() == "true")
			if parts.size() > 10:
				tbc.allow_double = (parts[10].to_lower() == "true")
			if parts.size() > 11:
				tbc.allow_short = (parts[11].to_lower() == "true")
			if parts.size() > 13:
				tbc.allow_fp8 = (parts[13].to_lower() == "true")
			if parts.size() > 14:
				tbc.allow_fp16 = (parts[14].to_lower() == "true")
			if parts.size() >= 21:
				tbc.fp8_exp_bits = int(parts[17])
				tbc.fp8_mant_bits = int(parts[18])
				tbc.fp16_exp_bits = int(parts[19])
				tbc.fp16_mant_bits = int(parts[20])
			if parts.size() > 21:
				tbc.slot_bytes = MemoryLayout.normalize_slot_bytes(int(parts[21]))
			if parts.size() > 22:
				tbc.use_byte_limit = (parts[22].to_lower() == "true")
			var parsed_type_slots: bool = false
			if parts.size() > 24 and not parts[24].strip_edges().is_empty():
				var slot_tokens: PackedStringArray = parts[24].strip_edges().split(SequenceCsvCodec.ITEMS_SEP, false)
				if slot_tokens.size() >= 6:
					tbc.slots_int = int(slot_tokens[0])
					tbc.slots_float = int(slot_tokens[1])
					tbc.slots_short = int(slot_tokens[2])
					tbc.slots_double = int(slot_tokens[3])
					tbc.slots_fp8 = int(slot_tokens[4])
					tbc.slots_fp16 = int(slot_tokens[5])
					parsed_type_slots = true
			if parts.size() > 25:
				tbc.star2_max_moves = maxi(0, int(parts[25]))
			if parts.size() > 26 and not parts[26].strip_edges().is_empty():
				tbc.star3_best_solution_csv = SequenceCsvCodec.backpack_csv_from_items_field(parts[26])
				var exp_types: PackedStringArray = PackedStringArray()
				for item in tbc.star3_best_solution_csv.split(",", false):
					var tok: String = str(item).strip_edges().to_lower()
					if tok.is_empty():
						continue
					if tok.ends_with("_fp16"):
						tok = "fp16"
					elif tok.ends_with("_fp8"):
						tok = "fp8"
					elif tok.ends_with("_i"):
						tok = "int"
					elif tok.ends_with("_f"):
						tok = "float"
					elif tok.ends_with("_d"):
						tok = "double"
					elif tok.ends_with("_s"):
						tok = "short"
					exp_types.append(tok)
				tbc.expected_solution_types = exp_types
			if not parsed_type_slots:
				var per_row: int = maxi(1, int(parts[2]))
				tbc.slots_int = per_row
				tbc.slots_float = per_row if tbc.allow_float else 0
				tbc.slots_short = per_row if tbc.allow_short else 0
				tbc.slots_double = per_row if tbc.allow_double else 0
				tbc.slots_fp8 = per_row if tbc.allow_fp8 else 0
				tbc.slots_fp16 = per_row if tbc.allow_fp16 else 0
				if not tbc.randomize_values and not vals.is_empty():
					var int_count: int = 0
					var dec_count: int = 0
					for v_str in vals:
						if str(v_str).find(".") != -1:
							dec_count += 1
						else:
							int_count += 1
					var total_int_slots: int = tbc.slots_int + tbc.slots_short
					if total_int_slots < int_count:
						tbc.slots_int += (int_count - total_int_slots)
					var total_dec_slots: int = tbc.slots_float + tbc.slots_double + tbc.slots_fp8 + tbc.slots_fp16
					if total_dec_slots < dec_count:
						var deficit: int = dec_count - total_dec_slots
						if tbc.allow_float:
							tbc.slots_float += deficit
						elif tbc.allow_double:
							tbc.slots_double += deficit
						elif tbc.allow_fp16:
							tbc.slots_fp16 += deficit
						elif tbc.allow_fp8:
							tbc.slots_fp8 += deficit
			tbc.apply_constraints()
			step.config_type_box = tbc
		elif kind_tag == "C":
			if not PhaseSequenceStep.conversion_phases_enabled():
				continue
			step.kind = PhaseSequenceStep.Kind.CONVERSAO
			var cc := ConversionPhaseConfig.new()
			cc.num_bits = int(parts[1]) if parts.size() > 1 else 3
			cc.advance_delay_seconds = maxf(0.3, float(int(parts[2])) / 10.0) if parts.size() > 2 else 2.4
			var chal_field := SequenceCsvCodec.backpack_csv_from_items_field(parts[7])
			cc.set_challenges_from_csv(chal_field)
			cc.apply_constraints()
			step.config_conversao = cc
		elif kind_tag == "B":
			if not PhaseSequenceStep.binary_phases_enabled():
				continue
			step.kind = PhaseSequenceStep.Kind.BINARIO
			var bc := BinaryPhaseConfig.new()
			bc.fixed_left_bit = int(parts[1]) if parts.size() > 1 else 1
			bc.fixed_right_bit = int(parts[2]) if parts.size() > 2 else 0
			step.config_binario = bc
		else:
			continue
		step.sanitize_configs_for_kind()
		seq_list.steps.append(step)
	if seq_list.steps.is_empty():
		var non_empty_lines := 0
		for ln in lines:
			if not _sanitize_csv_line(ln).is_empty():
				non_empty_lines += 1
		return {
			"ok": false,
			"error": "CSV sem fases válidas (%d linha(s); início: %s)." % [non_empty_lines, _csv_debug_prefix(csv_str)],
			"file_name": ""
		}
	_push_undo_snapshot("Importar sequência")
	var base_name = "Seq_Importada"
	var idx = 1
	var file_name = base_name + ".tres"
	while file_manager.sequences.has(file_name):
		file_name = base_name + "_" + str(idx) + ".tres"
		idx += 1
	file_manager.sequences[file_name] = seq_list
	file_manager.save_sequence(file_name, seq_list)
	var item = _add_sequence_to_tree(file_name, seq_list)
	item.select(0)
	return {"ok": true, "error": "", "file_name": file_name}


func _on_btn_export_csv_pressed() -> void:
	_flush_active_phase_editor()
	var seq_list := _get_selected_sequence_list()
	if seq_list == null:
		_show_dialog("Exportar CSV", "Selecione uma sequência (ou uma fase dela) para exportar.")
		return
	var csv_str := _build_sequence_csv(seq_list)
	WebClipboardHelper.copy_text(csv_str)
	_show_dialog("Exportar CSV", "Sequência copiada para a área de transferência.\nCole com Ctrl+V onde quiser.")


func _on_btn_import_csv_pressed() -> void:
	if OS.has_feature("web"):
		WebClipboardHelper.request_paste(self, _on_web_csv_clipboard_ready)
		return
	var clip := DisplayServer.clipboard_get().strip_edges()
	if _looks_like_sequence_csv(clip):
		var result := _import_sequence_from_csv(clip)
		if not result.get("ok", false):
			_show_dialog("Erro de Importação", str(result.get("error", "?")))
			return
		_show_dialog("Sucesso", "Sequência importada: " + str(result.get("file_name", "")))
		return
	_open_csv_import_dialog(clip, "Nenhum CSV válido encontrado no Ctrl+C. Cole o CSV abaixo (começando com KIND,) e clique em «Importar».")


func _looks_like_sequence_csv(txt: String) -> bool:
	var t := _sanitize_csv_text(txt)
	if t.strip_edges().is_empty():
		return false
	for ln in t.split("\n"):
		var s := _sanitize_csv_line(ln)
		if _is_csv_header_line(s) or _is_csv_phase_row(s):
			return true
	return false


func _on_web_csv_clipboard_ready(clip_text: String, ok: bool) -> void:
	var clean := _sanitize_csv_text(clip_text).strip_edges()
	if ok and _looks_like_sequence_csv(clean):
		var result := _import_sequence_from_csv(clean)
		if not result.get("ok", false):
			_show_dialog("Erro de Importação", str(result.get("error", "?")))
			return
		_show_dialog("Sucesso", "Sequência importada: " + str(result.get("file_name", "")))
		return
	var msg := "O navegador bloqueou a leitura direta da área de transferência.\nPressione Ctrl+V aqui ou clique em «Colar via Navegador»."
	if ok and not clean.is_empty():
		msg = "O texto copiado não parece um CSV de fases válido. Confira ou cole o CSV abaixo e clique em «Importar»."
	_open_csv_import_dialog(clean, msg)


func _ensure_csv_import_dialog() -> void:
	if _csv_import_layer != null and is_instance_valid(_csv_import_layer):
		return

	_csv_import_layer = CanvasLayer.new()
	_csv_import_layer.layer = 120
	_csv_import_layer.visible = false
	add_child(_csv_import_layer)

	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	_csv_import_layer.add_child(root)

	var dim := ColorRect.new()
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.08, 0.03, 0.05, 0.78)
	dim.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			_close_csv_import_dialog()
	)
	root.add_child(dim)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(720, 430)
	panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_KEEP_SIZE, 0)
	panel.anchor_left = 0.5
	panel.anchor_top = 0.5
	panel.anchor_right = 0.5
	panel.anchor_bottom = 0.5
	panel.offset_left = -360
	panel.offset_top = -215
	panel.offset_right = 360
	panel.offset_bottom = 215
	var board_sb := StyleBoxFlat.new()
	board_sb.bg_color = Color(0.50, 0.17, 0.25, 0.99)
	board_sb.border_color = Color(0.12, 0.04, 0.06, 1.0)
	board_sb.set_border_width_all(4)
	board_sb.set_corner_radius_all(4)
	panel.add_theme_stylebox_override("panel", board_sb)
	root.add_child(panel)

	var shell := VBoxContainer.new()
	shell.add_theme_constant_override("separation", 0)
	panel.add_child(shell)

	var header := PanelContainer.new()
	var hdr_sb := StyleBoxFlat.new()
	hdr_sb.bg_color = Color(0.31, 0.10, 0.16, 1.0)
	hdr_sb.border_color = Color(0.12, 0.04, 0.06, 1.0)
	hdr_sb.border_width_bottom = 3
	hdr_sb.content_margin_left = 14
	hdr_sb.content_margin_right = 14
	hdr_sb.content_margin_top = 8
	hdr_sb.content_margin_bottom = 8
	header.add_theme_stylebox_override("panel", hdr_sb)
	shell.add_child(header)

	var title_lbl := Label.new()
	title_lbl.text = "Importar Sequência (CSV)"
	title_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title_lbl.add_theme_font_size_override("font_size", 20)
	title_lbl.add_theme_color_override("font_color", Color(0.99, 0.94, 0.84, 1.0))
	title_lbl.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	title_lbl.add_theme_constant_override("outline_size", 3)
	header.add_child(title_lbl)

	var body_margin := MarginContainer.new()
	body_margin.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body_margin.add_theme_constant_override("margin_left", 16)
	body_margin.add_theme_constant_override("margin_right", 16)
	body_margin.add_theme_constant_override("margin_top", 12)
	body_margin.add_theme_constant_override("margin_bottom", 12)
	shell.add_child(body_margin)

	var body_vbox := VBoxContainer.new()
	body_vbox.add_theme_constant_override("separation", 10)
	body_margin.add_child(body_vbox)

	_csv_import_status = Label.new()
	_csv_import_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_csv_import_status.add_theme_font_size_override("font_size", 14)
	_csv_import_status.add_theme_color_override("font_color", Color(0.96, 0.95, 0.94, 1.0))
	_csv_import_status.add_theme_color_override("font_outline_color", Color(0, 0, 0, 1))
	_csv_import_status.add_theme_constant_override("outline_size", 3)
	body_vbox.add_child(_csv_import_status)

	_csv_import_edit = TextEdit.new()
	_csv_import_edit.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_csv_import_edit.custom_minimum_size = Vector2(0, 220)
	_csv_import_edit.wrap_mode = TextEdit.LINE_WRAPPING_NONE
	_csv_import_edit.placeholder_text = "KIND,CAPACITY,SLOTS_M,..."
	var ed_sb := StyleBoxFlat.new()
	ed_sb.bg_color = Color(0.22, 0.08, 0.12, 0.97)
	ed_sb.border_color = Color(0.84, 0.56, 0.34, 0.95)
	ed_sb.set_border_width_all(2)
	ed_sb.set_corner_radius_all(3)
	ed_sb.content_margin_left = 8
	ed_sb.content_margin_right = 8
	ed_sb.content_margin_top = 8
	ed_sb.content_margin_bottom = 8
	_csv_import_edit.add_theme_stylebox_override("normal", ed_sb)
	_csv_import_edit.add_theme_stylebox_override("focus", ed_sb)
	_csv_import_edit.add_theme_color_override("font_color", Color(0.96, 0.95, 0.94, 1.0))
	_csv_import_edit.text_changed.connect(func() -> void:
		if _csv_import_status == null:
			return
		if _csv_import_edit.text.strip_edges().is_empty():
			_csv_import_status.text = "Cole o texto CSV abaixo (Ctrl+V) e clique em «Importar»."
		else:
			_csv_import_status.text = "CSV preenchido. Clique em «Importar»."
	)
	body_vbox.add_child(_csv_import_edit)

	var footer := PanelContainer.new()
	var ftr_sb := hdr_sb.duplicate() as StyleBoxFlat
	ftr_sb.border_width_bottom = 0
	ftr_sb.border_width_top = 3
	footer.add_theme_stylebox_override("panel", ftr_sb)
	shell.add_child(footer)

	var btns := HBoxContainer.new()
	btns.alignment = BoxContainer.ALIGNMENT_CENTER
	btns.add_theme_constant_override("separation", 10)
	footer.add_child(btns)

	var btn_paste := Button.new()
	btn_paste.text = "Colar"
	btn_paste.icon = UiIcons.get_icon("paste")
	btn_paste.custom_minimum_size = Vector2(110, 38)
	btn_paste.pressed.connect(func() -> void:
		WebClipboardHelper.request_paste(self, func(txt: String, ok: bool) -> void:
			var clean := _sanitize_csv_text(txt)
			if ok and not clean.strip_edges().is_empty():
				_csv_import_edit.text = clean
				_csv_import_status.text = "CSV colado! Clique em «Importar»."
			else:
				_csv_import_status.text = "Não foi possível ler automaticamente. Use Ctrl+V ou «Colar via Navegador»."
		)
	)
	btns.add_child(btn_paste)

	var btn_browser := Button.new()
	btn_browser.text = "Colar via Navegador"
	btn_browser.icon = UiIcons.get_icon("paste")
	btn_browser.custom_minimum_size = Vector2(190, 38)
	btn_browser.visible = OS.has_feature("web")
	btn_browser.pressed.connect(func() -> void:
		WebClipboardHelper.open_web_textarea_overlay("Importar Sequência (CSV)", "KIND,CAPACITY,SLOTS_M,...")
	)
	btns.add_child(btn_browser)

	var btn_import := Button.new()
	btn_import.text = "Importar"
	btn_import.icon = UiIcons.get_icon("play")
	btn_import.custom_minimum_size = Vector2(130, 38)
	btn_import.pressed.connect(func() -> void:
		_try_import_from_csv_dialog(_csv_import_edit.text)
	)
	btns.add_child(btn_import)

	var btn_cancel := Button.new()
	btn_cancel.text = "Cancelar"
	btn_cancel.custom_minimum_size = Vector2(110, 38)
	btn_cancel.pressed.connect(_close_csv_import_dialog)
	btns.add_child(btn_cancel)

	PanelArtLoader.skin_all_buttons(root)


func _open_csv_import_dialog(initial_text: String = "", status_msg: String = "") -> void:
	_ensure_csv_import_dialog()
	_csv_import_edit.text = _sanitize_csv_text(initial_text)
	_csv_import_status.text = status_msg if not status_msg.is_empty() else "Cole o texto CSV abaixo (Ctrl+V) e clique em «Importar»."
	_csv_import_layer.visible = true
	_csv_import_edit.grab_focus()
	if OS.has_feature("web"):
		_csv_web_polling = true
		WebClipboardHelper.set_web_paste_listener_active(true)
		set_process(true)


func _close_csv_import_dialog() -> void:
	_csv_web_polling = false
	if OS.has_feature("web"):
		WebClipboardHelper.set_web_paste_listener_active(false)
		WebClipboardHelper.close_web_textarea_overlay()
	set_process(false)
	if _csv_import_layer != null and is_instance_valid(_csv_import_layer):
		_csv_import_layer.visible = false


func _try_import_from_csv_dialog(raw_csv: String) -> void:
	var clean := _sanitize_csv_text(raw_csv).strip_edges()
	if clean.is_empty():
		if _csv_import_status:
			_csv_import_status.text = "Cole o texto CSV abaixo antes de clicar em «Importar»."
		return
	var result := _import_sequence_from_csv(clean)
	if not result.get("ok", false):
		if _csv_import_status:
			_csv_import_status.text = "CSV inválido: " + str(result.get("error", "?"))
		return
	_close_csv_import_dialog()
	_show_dialog("Sucesso", "Sequência importada: " + str(result.get("file_name", "")))


func _on_btn_export_qr_pressed() -> void:
	_flush_active_phase_editor()
	var seq_list := _get_selected_sequence_list()
	if seq_list == null:
		_show_dialog("QR da Sequência", "Selecione uma sequência (ou uma fase dela) para gerar o QR.")
		return
	var csv_str := _build_sequence_csv(seq_list)
	var encoded: Dictionary = SequenceQrCodec.encode_csv(csv_str)
	if not encoded.get("ok", false):
		_show_dialog("QR da Sequência", str(encoded.get("error", "Falha ao codificar.")))
		return
	var tex: ImageTexture = SequenceQrCodec.make_texture(str(encoded.get("payload", "")))
	if tex == null:
		_show_dialog("QR da Sequência", "Falha ao gerar a imagem do QR.")
		return
	var info := "CSV %d bytes → %d comprimidos. Escaneie com o celular ou copie o payload." % [
		int(encoded.get("bytes_raw", 0)),
		int(encoded.get("bytes_zip", 0)),
	]
	if _qr_dialog.has_method("setup_export"):
		_qr_dialog.setup_export(str(encoded.get("payload", "")), tex, info)
	_qr_dialog.popup_centered(_qr_dialog.size)


func _on_btn_import_qr_pressed() -> void:
	if _qr_dialog.has_method("setup_import"):
		_qr_dialog.setup_import()
	_qr_dialog.popup_centered(_qr_dialog.size)


func _on_qr_import_requested(csv_text: String) -> void:
	var result := _import_sequence_from_csv(csv_text)
	if not result.get("ok", false):
		_show_dialog("Importar QR", str(result.get("error", "?")))
		return
	_show_dialog("Sucesso", "Sequência importada: " + str(result.get("file_name", "")))
