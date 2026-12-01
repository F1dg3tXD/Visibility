extends Node

@export_file("*.tscn") var main_menu_scene_path : String

func _on_scrolling_credits_end_reached() -> void:
	SceneLoader.load_scene(main_menu_scene_path)
