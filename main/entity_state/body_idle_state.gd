class_name BodyIdleState extends BodyState




func initialize(_entity: Entity, _state_machine: StateMachine) -> void:

	super(_entity, _state_machine)




func enter() -> void:

	super()

	var movement_component = entity.get_component(MovementComponent)

	if movement_component:

		movement_component.move_started.connect(_on_move_started)

	var dir = "down" if entity.face_dir.y > 0.0 else "up"

	animation_component.play_body_animation("idle_%s" % dir)




func exit() -> void:

	super()

	var movement_component = entity.get_component(MovementComponent)

	if movement_component and movement_component.move_started.is_connected(_on_move_started):

		movement_component.move_started.disconnect(_on_move_started)







func _on_move_started() -> void:

	state_machine.request_body_state(BodyMovingState)

