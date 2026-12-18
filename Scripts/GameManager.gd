class_name GameManager
extends Node

# Signals
signal on_process(delta : float)
signal on_tick(delta : float)

var tick_timer : float
@export var tick_cooldown : float = 1

var pause_timers : bool

var time_passed : float

@export_category("Timers")
@export var time_true_ending : float = 300
@export var tutorial_duration : float = 60
@export var interruption_frequency : float = 60
@export var interruption_time_before_death : float = 7.5
@export var lightbulb_blink_frequency : float = 13
var is_in_tutorial : bool
var interruption_timer : float = 0
var interruption_death_timer : float = 0
var lightbulb_blink_timer : float = 0

@export_category("References")
@export var player_controller : PlayerController
@export var monster_model : MonsterModelManager
@export var interruptions : Array[Interactable]
@export var interruption_texts : Array[String]
@export var phone_interactable : InteractableModelAndLight
@export var lightbulb_interactable : InteractableLightbulb
@export var true_end_screen : TrueEndScreen
@export var interruption_manager : InterruptionManager

@export_category("Ending")
@export_file("*.tscn")  var END_SCREEN_PATH : String
static var current_ending: EndingTypes
enum EndingTypes {
	BadKawaii,
	BadKowaii,
	Good
}
var has_ended : bool

func _ready() -> void:
	IncrementalGameManager.setup(tick_cooldown)
	pause_timers = false
	has_ended = false
	
	interruption_timer = interruption_frequency
	interruption_manager.on_interruption_stopped.connect(_on_interruption_stopped)
	
	# Start tutorial with a short delay for setup
	get_tree().create_timer(0.1).timeout.connect(start_tutorial)
	
func _process(delta: float) -> void:
	if interruption_death_timer > 0:
		interruption_death_timer -= delta
		if interruption_death_timer <= 0:
			_game_end(EndingTypes.BadKowaii)
	
	if pause_timers or has_ended:
		return
		
	time_passed += delta
	if time_passed > time_true_ending:
		_game_end(EndingTypes.Good)
	
	# Check for death
	if IncrementalGameManager.monster.get_stat_by_type(Monster.MonsterStatType.SATISFACTION).current_value <= 0.5:
		game_end()
	
	on_process.emit(delta)
	IncrementalGameManager.tick(delta)
	
	tick_timer -= delta
	if tick_timer <= 0:
		on_tick.emit(tick_cooldown)
		
		tick_timer = tick_cooldown
		
	if is_in_tutorial:
		return
	
	interruption_timer -= delta
	if interruption_timer <= 0:
		trigger_interruption()
		interruption_timer = interruption_frequency
	
	lightbulb_blink_timer -= delta
	if lightbulb_blink_timer <= 0:
		lightbulb_interactable.blink()
		lightbulb_blink_timer = lightbulb_blink_frequency

func start_tutorial():
	is_in_tutorial = true
	player_controller.start_tutorial_mode()
	get_tree().create_timer(tutorial_duration).timeout.connect(end_tutorial)
	AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.Onboarding)

func end_tutorial():
	is_in_tutorial = false
	player_controller.end_tutorial_mode()
	phone_interactable.interact()
	AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.Kawaii)
	
	tick_timer = tick_cooldown
	interruption_timer = interruption_frequency
	lightbulb_blink_timer = lightbulb_blink_frequency

func trigger_interruption() -> void:
	var index := RandomNumberGenerator.new().randi_range(0, interruptions.size() - 1)
	var interruption := interruptions[index]

	interruption.interact()
	interruption_manager.start_interruption(interruption_texts[index])
	interruption_death_timer = interruption_time_before_death
	pause_timers = true

	# Stop the interruption if the player interacts with that object again.
	# Connected after interact() so the call above doesn't trigger it.
	if not interruption.interacted.is_connected(interruption_manager.stop_interruption):
		interruption.interacted.connect(interruption_manager.stop_interruption, CONNECT_ONE_SHOT)

func _on_interruption_stopped() -> void:
	pause_timers = false
	interruption_timer = interruption_frequency
	interruption_death_timer = -50

func _unhandled_input(event: InputEvent) -> void:
	if OS.has_feature("editor") and event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_1:
			_game_end(EndingTypes.BadKawaii)
		elif event.keycode == KEY_2:
			_game_end(EndingTypes.BadKowaii)
		elif event.keycode == KEY_3:
			_game_end(EndingTypes.Good)

func game_end():
	if monster_model.monster_is_kawaii():
		_game_end(EndingTypes.BadKawaii)
	else:
		_game_end(EndingTypes.BadKowaii)

func _game_end(ending: EndingTypes) -> void:
	if has_ended:
		return
	
	has_ended = true
	current_ending = ending
	
	match ending:
		EndingTypes.BadKawaii:
			AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.MainMenu)
			get_tree().change_scene_to_file(END_SCREEN_PATH)

		EndingTypes.BadKowaii:
			AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.Screamer)
			get_tree().change_scene_to_file(END_SCREEN_PATH)

		EndingTypes.Good:
			player_controller.set_to_ending_mode()
			AudioAmbienceManager.set_mode(AudioAmbienceManager.AmbienceMode.GoodEnding)
			true_end_screen.activate()
	
	monster_model.switch_monster_type(MonsterModelManager.MonsterTypes.Kawaii)
