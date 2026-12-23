class_name MovementComponent extends Component


signal move_started

signal move_ended


enum MovementMode {

	NAV,

	DIR,

	INPUT,

}

@export var movement_mode: MovementMode

var last_move_velocity:= Vector2.ZERO





func get_input_dir() ->  Vector2:

	var input_dir:= Vector2.ZERO

	if Inputs.pressed_actions.has("move_left"):

		input_dir += Vector2.LEFT

	if Inputs.pressed_actions.has("move_right"):

		input_dir += Vector2.RIGHT

	if Inputs.pressed_actions.has("move_up"):

		input_dir += Vector2.UP

	if Inputs.pressed_actions.has("move_down"):

		input_dir += Vector2.DOWN

	return input_dir.normalized()




func get_move_speed() -> float:

	return entity.def.move_speed





func get_move_velocity() -> Vector2:

	var move_velocity:= Vector2.ZERO

	match movement_mode:

		MovementMode.INPUT:

			move_velocity = get_input_dir() * get_move_speed()

	return move_velocity






func _physics_process(_delta: float) -> void:

	if not active:

		return

	var move_velocity = get_move_velocity()

	if move_velocity == Vector2.ZERO and last_move_velocity != Vector2.ZERO:

		move_ended.emit()

	if move_velocity != Vector2.ZERO and last_move_velocity == Vector2.ZERO:

		move_started.emit()

	entity.velocity = last_move_velocity.move_toward(move_velocity, 20.0)

	entity.move_and_slide()

	last_move_velocity = entity.velocity