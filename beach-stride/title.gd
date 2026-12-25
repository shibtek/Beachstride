extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$settingpage.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func enter() -> void:
	get_tree().change_scene_to_file("res://background.tscn")


func SETTING() -> void:
	$settingpage.show()
