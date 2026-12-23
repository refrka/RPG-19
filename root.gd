extends Node



@export var launch_mode: Game.LaunchMode

@export var launch_scenes: Dictionary[Game.LaunchMode, PackedScene]

@export var input_configs: Array[InputConfig]






func _ready() -> void:

	Inputs.input_configs.assign(input_configs.duplicate(true))

	if launch_scenes.has(launch_mode):

		var scene = launch_scenes[launch_mode].instantiate()

		Game.change_scene(scene)




