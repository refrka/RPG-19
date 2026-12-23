class_name BodyMovingState extends BodyState





func enter() -> void:

	super()

	var movement_component = entity.get_component(MovementComponent)

	movement_component.move_ended.connect(_on_move_ended)




func exit() -> void:

	super()

	var movement_component = entity.get_component(MovementComponent)

	if movement_component.move_ended.is_connected(_on_move_ended):

		movement_component.move_ended.disconnect(_on_move_ended)




func _on_move_ended() -> void:

	state_machine.request_body_state(BodyIdleState)