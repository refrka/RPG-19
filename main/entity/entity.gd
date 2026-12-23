class_name Entity extends PhysicsBody2D


@export var component_root: Node


var initialized:= false

var active:= false


var component_registry: Dictionary[Script, Component]



func _ready() -> void:

	for component in component_root.get_children():

		component_registry[component.get_script()] = component




func initialize() -> void:

	initialized = true

	component_registry.values().map(func(c): c.initialize(self))




func activate() -> void:

	active = true

	component_registry.values().map(func(c): c.activate())



func deactivate() -> void:

	active = false

	component_registry.values().map(func(c): c.deactivate())







func get_component(script: Script) -> Component:

	if component_registry.has(script):

		return component_registry[script]

	return null