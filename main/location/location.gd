class_name Location extends Node2D


@export var entity_root: Node2D


var initialized:= false

var active:= false




func start() -> void:

	if not initialized:

		initialize()

	activate()

	Game.change_state(Game.State.ACTIVE)



func stop() -> void:

	deactivate()



func initialize() -> void:

	initialized = true

	entity_root.get_children().map(func(e): e.initialize())



func activate() -> void:

	active = true

	entity_root.get_children().map(func(e): e.activate())



func deactivate() -> void:

	active = false

	entity_root.get_children().map(func(e): e.deactivate())

