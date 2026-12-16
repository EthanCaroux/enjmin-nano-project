extends Node

@export var sprite : Sprite3D 
@export var STAT_TO_TARGET : Monster.MonsterStatType = Monster.MonsterStatType.CLEANLINESS

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.visible = false
	IncrementalGameManager.on_new_item.connect(new_item)

func new_item(item: Automatic) -> void:
	if(item.TARGETED_STAT == STAT_TO_TARGET):
		sprite.texture = item.SCENE_SPRITE_FULL
		sprite.visible = true
