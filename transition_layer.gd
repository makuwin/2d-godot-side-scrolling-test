extends CanvasLayer

@onready var rect = $ColorRect

func fade_to_scene(target_file: String) -> void:
	rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	var tween = create_tween()
	tween.tween_property(rect, "modulate:a", 1.0, 0.5)
	await tween.finished
	
	get_tree().change_scene_to_file("res://" + target_file + ".tscn")
	
	var tween_back = create_tween()
	tween_back.tween_property(rect, "modulate:a", 0.0, 0.5)
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
