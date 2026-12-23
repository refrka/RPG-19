class_name StateMachine extends Node

signal body_state_changed(new_state: BodyState)


@export var initial_body_state: BodyState

@export var body_state_root: Node


var body_states: Dictionary[Script, BodyState]

var initialized:= false

var active:= false

var entity: Entity

var current_body_state: BodyState



func _ready() -> void:

	for state in body_state_root.get_children():

		body_states[state.get_script()] = state



func initialize(_entity: Entity) -> void:

	initialized = true

	entity = _entity

	body_states.values().map(func(s): s.initialize(entity, self))



func activate() -> void:

	active = true

	if not current_body_state and initial_body_state:

		change_body_state(initial_body_state)

	else:

		current_body_state.enter()



func deactivate() -> void:

	active = false

	if current_body_state:

		current_body_state.exit()



func change_body_state(body_state: BodyState) -> void:

	if current_body_state == body_state and body_state.allow_reenter:

		current_body_state.enter()

		return

	if current_body_state:

		current_body_state.exit()

	current_body_state = body_state

	current_body_state.enter()

	body_state_changed.emit(body_state)



func request_body_state(script: Script) -> void:

	if body_states.has(script):

		change_body_state(body_states[script])