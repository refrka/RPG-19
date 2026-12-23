class_name EntityState extends Node


@export var allow_reenter:= false

var initialized:= false

var active:= false

var entity: Entity

var state_machine: StateMachine



var animation_component: AnimationComponent




func initialize(_entity: Entity, _state_machine: StateMachine) -> void:

	initialized = true

	entity = _entity

	state_machine = _state_machine

	animation_component = entity.get_component(AnimationComponent)





func enter() -> void:

	active = true




func exit() -> void:

	active = false