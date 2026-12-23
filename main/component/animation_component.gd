class_name AnimationComponent extends Component


signal body_animation_finished(anim_name: StringName)




func initialize(_entity: Entity) -> void:

	super(_entity)

	entity.body_anim_player.animation_finished.connect(_on_body_animation_finished)



func get_face_dir_string() -> String:

	var dir_string = ""

	match entity.face_dir:

		Vector2.RIGHT:

			dir_string = "right"

		Vector2.LEFT:

			dir_string = "left"

		Vector2.UP:

			dir_string = "up"

		Vector2.DOWN:

			dir_string = "down"

	return dir_string




func play_body_animation(anim_name: StringName) -> void:

	if entity.body_anim_player.has_animation("%s/%s" % [entity.def.entity_id, anim_name]):

		entity.body_anim_player.play("%s/%s" % [entity.def.entity_id, anim_name])

	elif entity.body_anim_player.has_animation(anim_name):

		entity.body_anim_player.play(anim_name)




func _on_body_animation_finished(anim_name: StringName) -> void:

	body_animation_finished.emit(anim_name)