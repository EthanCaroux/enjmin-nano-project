class_name MonsterModelManager
extends Node3D

enum MonsterTypes {
	Kawaii,
	Kowaii
}

enum MonsterAnims {
	Play,
	Eat,
	Sleep
}

var monster_type : MonsterTypes = MonsterTypes.Kawaii

@export var monster_size_scale : Vector2 = Vector2(1, 1.5)
var current_growth_state : int
var last_growth : float
var is_sad : bool = false

@export var monster_kawaii : Node3D
@export var monster_kowaii : Node3D

@export var kawaii_mouth : MeshInstance3D
@export var kawaii_eye_left : MeshInstance3D
@export var kawaii_eye_right : MeshInstance3D

@export var kawaii_material_mouth_idle : Material
@export var kawaii_material_mouth_idle_sad : Material
@export var kawaii_material_mouth_bite : Material
@export var kawaii_material_mouth_happy : Material
@export var kawaii_material_mouth_sleep : Material

@export var kawaii_material_eye_idle : Material
@export var kawaii_material_eye_idle_sad : Material
@export var kawaii_material_eye_bite : Material
@export var kawaii_material_eye_happy : Material
@export var kawaii_material_eye_sleep : Material

@export var anim_kawaii : AnimationPlayer
@export var anim_kowaii : AnimationPlayer

# Show kawaii version first
func _ready() -> void:
	switch_monster_type(MonsterTypes.Kawaii)
	ToolManager.on_tool_used.connect(on_tool_used)
	IncrementalGameManager.monster.on_transformation.connect(switch_to_kowaii)
	
	anim_kawaii.animation_finished.connect(_on_anim_finished.bind(anim_kawaii))
	anim_kowaii.animation_finished.connect(_on_anim_finished.bind(anim_kowaii))

func _process(delta: float) -> void:
	handle_growth()
	
# Checks if monster has grown
func handle_growth():
	var current_growth = IncrementalGameManager.monster.growth / 100
	var value = lerp(monster_size_scale.x, monster_size_scale.y, min(current_growth, 1))
	scale = Vector3(value, value, value)

func on_tool_used(tool_type : Monster.MonsterStatType):
	match tool_type:
		Monster.MonsterStatType.SATIATION:
			play_animation(MonsterAnims.Eat)
		Monster.MonsterStatType.CLEANLINESS:
			play_animation(MonsterAnims.Play)
		Monster.MonsterStatType.FUN:
			play_animation(MonsterAnims.Play)
		Monster.MonsterStatType.RESTFULNESS:
			play_animation(MonsterAnims.Sleep)
		Monster.MonsterStatType.SATISFACTION:
			play_animation(MonsterAnims.Play)

func set_kawaii_face(mouth : Material, eyes : Material) -> void:
	kawaii_mouth.material_override = mouth
	kawaii_eye_left.material_override = eyes
	kawaii_eye_right.material_override = eyes

func set_kawaii_idle_face() -> void:
	if is_sad:
		set_kawaii_face(kawaii_material_mouth_idle_sad, kawaii_material_eye_idle_sad)
	else:
		set_kawaii_face(kawaii_material_mouth_idle, kawaii_material_eye_idle)

func play_animation(type : MonsterAnims):
	if monster_type == MonsterTypes.Kawaii:
		match type:
			MonsterAnims.Play:
				set_kawaii_face(kawaii_material_mouth_happy, kawaii_material_eye_happy)
				anim_kawaii.play("HAPPY")
			MonsterAnims.Eat:
				set_kawaii_face(kawaii_material_mouth_bite, kawaii_material_eye_bite)
				anim_kawaii.play("BITE")
			MonsterAnims.Sleep:
				set_kawaii_face(kawaii_material_mouth_sleep, kawaii_material_eye_sleep)
				anim_kawaii.play("SLEEP")
	else:
		match type:
			MonsterAnims.Play:
				anim_kowaii.play("PLAY")
			MonsterAnims.Eat:
				anim_kowaii.play("BITE")
			MonsterAnims.Sleep:
				anim_kowaii.play("BARK")

func _on_anim_finished(anim_name: StringName, player: AnimationPlayer) -> void:
	if anim_name == &"IDLE":
		return
	if player == anim_kawaii:
		set_kawaii_idle_face()
	player.play("IDLE")

# Changes visible model and starts playing its anim
func switch_monster_type(value : MonsterTypes):
	monster_type = value
	match monster_type:
		MonsterTypes.Kawaii:
			monster_kowaii.visible = false
			monster_kawaii.visible = true
			anim_kawaii.play("IDLE")
			set_kawaii_idle_face()
			AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.Kawaii)
	
		MonsterTypes.Kowaii:
			monster_kawaii.visible = false
			monster_kowaii.visible = true
			anim_kowaii.play("IDLE")
			AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.Kowaii)

func switch_to_kowaii():
	switch_monster_type(MonsterTypes.Kowaii)

func monster_is_kawaii() -> bool:
	return monster_type == MonsterTypes.Kawaii
