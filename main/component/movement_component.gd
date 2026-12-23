class_name MovementComponent extends Component



enum MovementMode {

	NAV,

	DIR,

	INPUT,

}

@export var movement_mode: MovementMode

var last_move_velocity:= Vector2.ZERO





func get_input_dir() ->  Vector2:

	var input_dir:= Vector2.ZERO

	return input_dir



func get_move_velocity() -> Vector2:

	var move_velocity:= Vector2.ZERO

	match movement_mode:

		MovementMode.INPUT:

			pass

	return move_velocity






func _physics_process(_delta: float) -> void:

	entity.move_and_slide()

	last_move_velocity = entity.velocity