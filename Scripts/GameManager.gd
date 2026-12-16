# GameManager.gd
class_name GameManager
extends Node

# Signals
signal on_process(delta : float)
signal on_tick(delta : float)

var tick_timer : float
@export var tick_cooldown : float = 1

@export_category("Timers")
@export var tutorial_duration : float = 60
@export var audio_ambience_intensity_increase_cooldown : float = 60
@export var trigger_random_interactable_cooldown : float = 45
var is_in_tutorial : bool
var ambience_intensity_timer
var rand_interact_timer

@export_category("References")
@export var player_controller : PlayerController
@export var audio_ambience_manager : AudioAmbienceManager
@export var interactables : Array[Interactable]
@export var phone_interactable : InteractableModelAndLight

func _ready() -> void:
	IncrementalGameManager.setup(tick_cooldown)
	tick_timer = tick_cooldown
	ambience_intensity_timer = audio_ambience_intensity_increase_cooldown
	rand_interact_timer = trigger_random_interactable_cooldown
	
	# Start tutorial with a short delay for setup
	get_tree().create_timer(0.1).timeout.connect(start_tutorial)


func _process(delta: float) -> void:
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

func start_tutorial():
	is_in_tutorial = true
	player_controller.start_tutorial_mode()
	get_tree().create_timer(tutorial_duration).timeout.connect(end_tutorial)

func end_tutorial():
	is_in_tutorial = false
	player_controller.end_tutorial_mode()
	phone_interactable.interact()
