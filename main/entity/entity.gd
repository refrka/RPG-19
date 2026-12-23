class_name Entity extends PhysicsBody2D


@export var def: EntityDef

@export var body_sprite: Sprite2D

@export var body_anim_player: AnimationPlayer

@export var component_root: Node

@export var state_machine: StateMachine

@export var face_dir:= Vector2.RIGHT


var initialized:= false

var active:= false


var component_registry: Dictionary[Script, Component]





func _ready() -> void:

	for component in component_root.get_children():

		component_registry[component.get_script()] = component




func initialize() -> void:

	initialized = true

	component_registry.values().map(func(c): c.initialize(self))

	state_machine.initialize(self)




func activate() -> void:

	active = true

	component_registry.values().map(func(c): c.activate())

	state_machine.activate()



func deactivate() -> void:

	active = false

	component_registry.values().map(func(c): c.deactivate())

	state_machine.deactivate()







func get_component(script: Script) -> Component:

	if component_registry.has(script):

		return component_registry[script]

	return null
