extends Node


var input_configs: Array[InputConfig]

var current_input_config: InputConfig

var enabled_actions:= []

var disabled_actions:= []

var pressed_actions:= []


func _ready() -> void:

	Game.state_changed.connect(_on_game_state_changed)



func enable_action(action: StringName) -> void:

	if disabled_actions.has(action):

		disabled_actions.erase(action)

	if not current_input_config.allowed_actions.has(action) and not enabled_actions.has(action):

		enabled_actions.append(action)



func disable_action(action: StringName) -> void:

	if enabled_actions.has(action):

		enabled_actions.erase(action)

	if pressed_actions.has(action):

		pressed_actions.erase(action)

	if not disabled_actions.has(action):

		disabled_actions.append(action)



func is_action_allowed(action: StringName) -> bool:

	return get_allowed_actions().has(action)



func get_allowed_actions() -> Array:

	return current_input_config.allowed_actions + enabled_actions




func change_input_config(input_config: InputConfig) -> void:

	enabled_actions.clear()

	disabled_actions.clear()

	pressed_actions.clear()

	current_input_config = input_config




func _on_game_state_changed(state: Game.State) -> void:

	for config in input_configs:

		if config.game_state == state:

			change_input_config(config)







func _input(event: InputEvent) -> void:

	if event is InputEventKey:

		for action in get_allowed_actions():

			for _event in InputMap.action_get_events(action):

				if _event.physical_keycode == event.physical_keycode:

					if event.is_pressed():
						
						if not pressed_actions.has(action):

							pressed_actions.append(action)

					else:

						if pressed_actions.has(action):

							pressed_actions.erase(action)

					return

		get_viewport().set_input_as_handled()