class_name Component extends Node




var initialized:= false

var active:= false

var entity: Entity



func initialize(_entity: Entity) -> void:

	initialized = true

	entity = _entity



func activate() -> void:

	active = true



func deactivate() -> void:

	active = false