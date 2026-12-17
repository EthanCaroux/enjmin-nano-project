class_name MonsterModelManager
extends Node3D

enum MonsterTypes {
	Kawaii,
	Kowaii
}

enum MonsterAnims {
	Play,
	Bark,
	Bite
}

var monster_type : MonsterTypes = MonsterTypes.Kawaii

@export var monster_size_scale : Vector2 = Vector2(1, 1.5)
var current_growth_state : int
var last_growth : float

@export var monster_kawaii : Node3D
@export var monster_kowaii : Node3D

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
			play_animation(MonsterAnims.Bite)
		Monster.MonsterStatType.CLEANLINESS:
			play_animation(MonsterAnims.Bark)
		Monster.MonsterStatType.FUN:
			play_animation(MonsterAnims.Play)
		Monster.MonsterStatType.RESTFULNESS:
			play_animation(MonsterAnims.Bark)
		Monster.MonsterStatType.SATISFACTION:
			play_animation(MonsterAnims.Play)

func play_animation(type : MonsterAnims):
	if monster_type == MonsterTypes.Kawaii:
		anim_kawaii.play("HAPPY")
	else:
		match type:
			MonsterAnims.Play:
				anim_kowaii.play("PLAY")
			MonsterAnims.Bark:
				anim_kowaii.play("BARK")
			MonsterAnims.Bite:
				anim_kowaii.play("BITE")

func _on_anim_finished(anim_name: StringName, player: AnimationPlayer) -> void:
	# Guard against IDLE finishing itself, which would cause a replay loop
	# if IDLE isn't set to loop.
	if anim_name == &"IDLE":
		return
	player.play("IDLE")

# Changes visible model and starts playing its anim
func switch_monster_type(value : MonsterTypes):
	monster_type = value
	match monster_type:
		MonsterTypes.Kawaii:
			monster_kowaii.visible = false
			monster_kawaii.visible = true
			anim_kawaii.play("IDLE")
	
		MonsterTypes.Kowaii:
			monster_kawaii.visible = false
			monster_kowaii.visible = true
			anim_kowaii.play("IDLE")
			AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.Kowaii)

func switch_to_kowaii():
	switch_monster_type(MonsterTypes.Kowaii)

func monster_is_kawaii() -> bool:
	return monster_type == MonsterTypes.Kawaii
