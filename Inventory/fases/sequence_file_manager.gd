class_name SequenceFileManager
extends RefCounted

const SEQUENCES_DIR = "user://sequences"
## Arquivo padrão editado no Criador de Fases e usado pelo botão Começar.
const DEFAULT_PLAY_SEQUENCE_FILE := "Sequencia_Base.tres"
## Sequência base embutida (plano de aula — 14 fases) copiada na primeira vez que o app é aberto.
const BUNDLED_PEDAGOGICAL_SEQUENCE := "res://Inventory/fases/scenarios/sequencia_base.tres"
## Sequência compacta embutida (fases 2, 4, 10, 12 e 14) disponibilizada automaticamente no Criador de Fases.
const COMPACT_SEQUENCE_FILE := "Sequencia_2_4_10_12_14.tres"
const BUNDLED_COMPACT_SEQUENCE := "res://Inventory/fases/scenarios/sequencia_resumida_2_4_10_12_14.tres"
## Versão empacotada da sequência base; incremente ou edite sequencia_base.tres para atualizar automaticamente user://sequences/.
const BUNDLED_SEQUENCE_VERSION := 15
## Marcador que garante que, na primeira abertura do app em qualquer PC ou nova versão, a Sequencia_Base seja atualizada com os guias de introdução.
const BASE_SEQUENCE_INIT_MARKER := "user://sequences/.base_sequence_v14_pedagogical_intro_v6"
const COMPACT_SEQUENCE_INIT_MARKER := "user://sequences/.compact_seq_2_4_10_12_14_v1"
const ACTIVE_PLAY_SEQUENCE_MARKER := "user://sequences/.active_play_sequence"
var sequences: Dictionary = {}

func _init() -> void:
	_ensure_dir()

func _ensure_dir() -> void:
	var dir = DirAccess.open("user://")
	if not dir.dir_exists("sequences"):
		dir.make_dir("sequences")

func _bundled_sequence_signature() -> String:
	var bundled := load(BUNDLED_PEDAGOGICAL_SEQUENCE) as PhaseSequenceList
	if bundled == null:
		return "v%d" % BUNDLED_SEQUENCE_VERSION
	var file_md5 := FileAccess.get_md5(BUNDLED_PEDAGOGICAL_SEQUENCE) if FileAccess.file_exists(BUNDLED_PEDAGOGICAL_SEQUENCE) else ""
	var acc := "v%d:%s:%d" % [BUNDLED_SEQUENCE_VERSION, file_md5, bundled.steps.size()]
	for s in bundled.steps:
		if s is PhaseSequenceStep:
			acc += "|%d:%s:%s:%s:%s:%s" % [
				int(s.kind),
				s.custom_tutorial_title,
				s.custom_tutorial_text,
				_config_signature(s.config_mochila),
				_config_signature(s.config_type_box),
				_config_signature(s.config_raw_mochila),
			]
	return acc.sha256_text()

func _config_signature(cfg: Resource) -> String:
	if cfg == null:
		return "null"
	var parts: Array[String] = []
	for p in cfg.get_property_list():
		var usage: int = int(p.get("usage", 0))
		if (usage & PROPERTY_USAGE_STORAGE) != 0:
			var pname: String = str(p.get("name", ""))
			if pname != "script" and pname != "resource_local_to_scene":
				parts.append("%s=%s" % [pname, str(cfg.get(pname))])
	return String(",").join(parts)

func _ensure_first_run_base_sequence() -> void:
	var sig := _bundled_sequence_signature()
	if FileAccess.file_exists(BASE_SEQUENCE_INIT_MARKER):
		var existing := FileAccess.get_file_as_string(BASE_SEQUENCE_INIT_MARKER).strip_edges()
		if existing == sig:
			return
	_create_base_sequence(DEFAULT_PLAY_SEQUENCE_FILE)
	var f := FileAccess.open(BASE_SEQUENCE_INIT_MARKER, FileAccess.WRITE)
	if f:
		f.store_string(sig + "\n")
		f.close()

func _ensure_first_run_compact_sequence() -> void:
	var target_path := SEQUENCES_DIR + "/" + COMPACT_SEQUENCE_FILE
	if FileAccess.file_exists(COMPACT_SEQUENCE_INIT_MARKER):
		return
	var bundled := load(BUNDLED_COMPACT_SEQUENCE) as PhaseSequenceList
	if bundled == null or bundled.steps.is_empty():
		return
	var to_save := bundled.duplicate(true) as PhaseSequenceList
	var err := ResourceSaver.save(to_save, target_path)
	if err != OK:
		push_warning("Não foi possível salvar %s (%s)." % [target_path, error_string(err)])
	var f := FileAccess.open(COMPACT_SEQUENCE_INIT_MARKER, FileAccess.WRITE)
	if f:
		f.store_string("v1\n")
		f.close()

func restore_base_sequence() -> PhaseSequenceList:
	var seq := _create_base_sequence(DEFAULT_PLAY_SEQUENCE_FILE)
	var sig := _bundled_sequence_signature()
	var f := FileAccess.open(BASE_SEQUENCE_INIT_MARKER, FileAccess.WRITE)
	if f:
		f.store_string(sig + "\n")
		f.close()
	return seq

func get_active_play_sequence_file() -> String:
	if FileAccess.file_exists(ACTIVE_PLAY_SEQUENCE_MARKER):
		var saved := FileAccess.get_file_as_string(ACTIVE_PLAY_SEQUENCE_MARKER).strip_edges()
		if not saved.is_empty():
			if sequences.has(saved) or (sequences.is_empty() and FileAccess.file_exists(SEQUENCES_DIR + "/" + saved)):
				return saved
	if sequences.has(DEFAULT_PLAY_SEQUENCE_FILE) or FileAccess.file_exists(SEQUENCES_DIR + "/" + DEFAULT_PLAY_SEQUENCE_FILE):
		return DEFAULT_PLAY_SEQUENCE_FILE
	if not sequences.is_empty():
		var keys := sequences.keys()
		keys.sort()
		return str(keys[0])
	return DEFAULT_PLAY_SEQUENCE_FILE


func set_active_play_sequence_file(file_name: String) -> bool:
	var target := file_name.strip_edges()
	if target.is_empty():
		return false
	if not sequences.has(target) and not FileAccess.file_exists(SEQUENCES_DIR + "/" + target):
		return false
	_ensure_dir()
	var f := FileAccess.open(ACTIVE_PLAY_SEQUENCE_MARKER, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(target + "\n")
	f.close()
	return true


func clear_active_play_sequence_file() -> void:
	if FileAccess.file_exists(ACTIVE_PLAY_SEQUENCE_MARKER):
		DirAccess.remove_absolute(ACTIVE_PLAY_SEQUENCE_MARKER)


func get_ordered_sequence_names() -> Array:
	var keys := sequences.keys()
	keys.sort()
	if keys.has(COMPACT_SEQUENCE_FILE):
		keys.erase(COMPACT_SEQUENCE_FILE)
		keys.push_front(COMPACT_SEQUENCE_FILE)
	if keys.has(DEFAULT_PLAY_SEQUENCE_FILE):
		keys.erase(DEFAULT_PLAY_SEQUENCE_FILE)
		keys.push_front(DEFAULT_PLAY_SEQUENCE_FILE)
	var active_file := get_active_play_sequence_file()
	if keys.has(active_file):
		keys.erase(active_file)
		keys.push_front(active_file)
	return keys

func load_all_sequences() -> Dictionary:
	sequences.clear()
	_ensure_first_run_base_sequence()
	_ensure_first_run_compact_sequence()
	var dir = DirAccess.open(SEQUENCES_DIR)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if not dir.current_is_dir() and file_name.ends_with(".tres"):
				var res = ResourceLoader.load(SEQUENCES_DIR + "/" + file_name, "", ResourceLoader.CACHE_MODE_REPLACE)
				if res is PhaseSequenceList:
					sequences[file_name] = res
			file_name = dir.get_next()
			
	if not sequences.has(DEFAULT_PLAY_SEQUENCE_FILE):
		_create_base_sequence(DEFAULT_PLAY_SEQUENCE_FILE)
		
	return sequences

func get_play_sequence() -> PhaseSequenceList:
	load_all_sequences()
	var seq := _find_default_sequence()
	if seq != null and not seq.steps.is_empty():
		return seq
	return _create_base_sequence(DEFAULT_PLAY_SEQUENCE_FILE)

func _find_default_sequence() -> PhaseSequenceList:
	if sequences.is_empty():
		return null
	var active_file := get_active_play_sequence_file()
	if sequences.has(active_file):
		var active_seq := sequences[active_file] as PhaseSequenceList
		if active_seq != null and not active_seq.steps.is_empty():
			return active_seq
	if sequences.has(DEFAULT_PLAY_SEQUENCE_FILE):
		return sequences[DEFAULT_PLAY_SEQUENCE_FILE] as PhaseSequenceList
	var keys := get_ordered_sequence_names()
	return sequences[keys[0]] as PhaseSequenceList

func get_play_steps() -> Array:
	var seq := get_play_sequence()
	if seq == null:
		return []
	var steps := seq.to_runtime_array()
	if steps.is_empty():
		push_warning("Sequência '%s' sem fases." % DEFAULT_PLAY_SEQUENCE_FILE)
	return steps

func _create_base_sequence(file_name: String) -> PhaseSequenceList:
	# Preferir a sequência pedagógica embutida no projeto.
	var bundled := load(BUNDLED_PEDAGOGICAL_SEQUENCE) as PhaseSequenceList
	if bundled != null and not bundled.steps.is_empty():
		var to_save := bundled.duplicate(true) as PhaseSequenceList
		var path := SEQUENCES_DIR + "/" + file_name
		var err := ResourceSaver.save(to_save, path)
		if err != OK:
			push_warning("Não foi possível salvar %s (%s). Usando sequência embutida." % [path, error_string(err)])
		sequences[file_name] = to_save
		return to_save

	var seq = PhaseSequenceList.new()

	var step1 = PhaseSequenceStep.new()
	step1.kind = PhaseSequenceStep.Kind.MOCHILA
	step1.config_mochila = ConfigGenerator.generate_knapsack_config(8, 8, 10, 4, 1, 10, "", 6, false)
	seq.steps.append(step1)

	var step2 = PhaseSequenceStep.new()
	step2.kind = PhaseSequenceStep.Kind.TYPE_BOX
	step2.config_type_box = ConfigGenerator.generate_type_box_config(12, ["7", "3.14", "1"])
	step2.config_type_box.expected_solution_types = PackedStringArray(["int", "float", "int"])
	seq.steps.append(step2)

	ResourceSaver.save(seq, SEQUENCES_DIR + "/" + file_name)
	sequences[file_name] = seq
	return seq

func create_new_sequence(file_name: String) -> PhaseSequenceList:
	var seq = PhaseSequenceList.new()
	var step = PhaseSequenceStep.new()
	step.kind = PhaseSequenceStep.Kind.MOCHILA
	step.config_mochila = ConfigGenerator.generate_knapsack_config()
	seq.steps.append(step)
	
	ResourceSaver.save(seq, SEQUENCES_DIR + "/" + file_name)
	sequences[file_name] = seq
	return seq

func save_sequence(file_name: String, seq: PhaseSequenceList) -> bool:
	if not sequences.has(file_name):
		return false
	# Evita configs órfãs de outros tipos “grudarem” no .tres e
	# sobrescreverem o kind na próxima edição/reimportação.
	for s in seq.steps:
		if s is PhaseSequenceStep:
			(s as PhaseSequenceStep).sanitize_configs_for_kind()
	var path := SEQUENCES_DIR + "/" + file_name
	var err := ResourceSaver.save(seq, path)
	if err != OK:
		push_error("Erro ao salvar sequência %s: %s" % [file_name, error_string(err)])
		return false
	sequences[file_name] = seq
	return true

func delete_sequence(file_name: String) -> void:
	var was_active := (file_name == get_active_play_sequence_file())
	var path = SEQUENCES_DIR + "/" + file_name
	if DirAccess.dir_exists_absolute(SEQUENCES_DIR) and FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)
	sequences.erase(file_name)
	if was_active:
		clear_active_play_sequence_file()

func rename_sequence(old_file: String, new_file: String) -> bool:
	if not sequences.has(old_file) or sequences.has(new_file):
		return false
	var was_active := (old_file == get_active_play_sequence_file())
	var seq = sequences[old_file]
	sequences.erase(old_file)
	sequences[new_file] = seq
	var err = DirAccess.rename_absolute(SEQUENCES_DIR + "/" + old_file, SEQUENCES_DIR + "/" + new_file)
	if err == OK and was_active:
		set_active_play_sequence_file(new_file)
	return err == OK
