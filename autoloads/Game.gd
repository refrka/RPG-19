extends Node


signal state_changed(new_state: State)


enum LaunchMode {

	NORMAL,

	DEBUG,

}

enum State {

	MAIN_MENU,

	ACTIVE,

	PAUSED,

}


@onready var main_menu_scene:= preload("res://main_menu.tscn")


var player: Player

var state: State

var current_scene: Node




func change_state(_state: State) -> void:

	if state == _state:

		return

	state = _state

	state_changed.emit(state)




func change_scene(scene: Node) -> void:

	if current_scene:

		if current_scene.has_method("stop"):

			current_scene.stop()

			remove_child(current_scene)

			current_scene.queue_free()

	add_child(scene)

	if scene.has_method("start"):

		scene.start()





func load_main_menu() -> void:

	var main_menu = main_menu_scene.instantiate()

	change_scene(main_menu)





func hold_player() -> void:

	if player.get_parent() != null and player.get_parent() != self:

		player.reparent(self)





func get_player() -> Player:

	if not player:

		player = get_tree().get_first_node_in_group("player")

	if not player:

		player = load("res://main/entity/player.tscn").instantiate()

		add_child(player)

		player.initialize()

		player.hide()

	return player