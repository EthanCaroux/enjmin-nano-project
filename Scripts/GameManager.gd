class_name GameManager
extends Node

# Signals
signal on_process(delta : float)
signal on_tick(delta : float)

var tick_timer : float
@export var tick_cooldown : float = 1

var pause_timers : bool

@export_category("Timers")
@export var tutorial_duration : float = 60
@export var audio_ambience_intensity_increase_cooldown : float = 60
@export var trigger_random_interactable_cooldown : float = 46
@export var trigger_lightbulb_blink : float = 13
var is_in_tutorial : bool
var ambience_intensity_timer
var rand_interact_timer
var lightbulb_blink_timer

@export_category("References")
@export var player_controller : PlayerController
@export var monster_model : MonsterModelManager
@export var audio_ambience_manager : AudioAmbienceManager
@export var interactables : Array[Interactable]
@export var phone_interactable : InteractableModelAndLight
@export var lightbulb_interactable : InteractableLightbulb

@export_category("Ending")
@export_file("*.tscn")  var END_SCREEN_PATH : String
static var current_ending: EndingTypes
enum EndingTypes {
	BadKawaii,
	BadKowaii,
	Good
}

func _ready() -> void:
	IncrementalGameManager.setup(tick_cooldown)
	tick_timer = tick_cooldown
	ambience_intensity_timer = audio_ambience_intensity_increase_cooldown
	rand_interact_timer = trigger_random_interactable_cooldown
	lightbulb_blink_timer = trigger_lightbulb_blink
	
	# Start tutorial with a short delay for setup
	get_tree().create_timer(0.1).timeout.connect(start_tutorial)

func _process(delta: float) -> void:
	# Check for death
	if IncrementalGameManager.monster.get_stat_by_type(Monster.MonsterStatType.SATISFACTION).current_value <= 0.5:
		game_end_auto()
	
	if pause_timers:
		return
	
	on_process.emit(delta)
	IncrementalGameManager.tick(delta)
	
	tick_timer -= delta
	if tick_timer <= 0:
		on_tick.emit(tick_cooldown)
		
		tick_timer = tick_cooldown
	
	ambience_intensity_timer -= delta
	if ambience_intensity_timer <= 0:
		audio_ambience_manager.increase_flipometre()
		ambience_intensity_timer = audio_ambience_intensity_increase_cooldown
	
	if is_in_tutorial:
		return
	
	rand_interact_timer -= delta
	if rand_interact_timer <= 0:
		var rand_int = RandomNumberGenerator.new().randi_range(0, interactables.size()-1)
		interactables[rand_int].interact()
		rand_interact_timer = trigger_random_interactable_cooldown
	
	lightbulb_blink_timer -= delta
	if lightbulb_blink_timer <= 0:
		lightbulb_interactable.blink()
		lightbulb_blink_timer = trigger_lightbulb_blink

func start_tutorial():
	is_in_tutorial = true
	player_controller.start_tutorial_mode()
	get_tree().create_timer(tutorial_duration).timeout.connect(end_tutorial)

func end_tutorial():
	is_in_tutorial = false
	player_controller.end_tutorial_mode()
	phone_interactable.interact()

func go_to_ending(ending: EndingTypes) -> void:
	current_ending = ending
	get_tree().change_scene_to_file(END_SCREEN_PATH)

func game_end_auto():
	if monster_model.monster_is_kawaii():
		game_end(EndingTypes.BadKawaii)
	else:
		game_end(EndingTypes.BadKowaii)

func game_end(ending: EndingTypes) -> void:
	match ending:
		EndingTypes.BadKawaii:
			go_to_ending(ending)

		EndingTypes.BadKowaii:
			audio_ambience_manager.force_max_flipometre()
			go_to_ending(ending)

		EndingTypes.Good:
			player_controller.is_in_ending_mode = true
			audio_ambience_manager.force_max_flipometre()
