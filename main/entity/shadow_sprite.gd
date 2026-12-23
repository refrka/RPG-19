class_name ShadowSprite extends Sprite2D



@export var entity: Entity





func _process(_delta: float) -> void:

	if entity:

		global_position = entity.global_position