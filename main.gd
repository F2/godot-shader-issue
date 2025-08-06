extends Node3D

@onready var box: MeshInstance3D = %Box
@onready var shader_container: Node3D = %ShaderContainer

var overlay: CanvasLayer = null
var explosion: Node3D = null

func _process(delta: float) -> void:
	box.rotate_y(delta)

func _on_enable_shader_a_toggled(toggled_on: bool) -> void:
	if toggled_on:
		overlay = load("uid://bl6sug7arlkc5").instantiate()
		shader_container.add_child(overlay)
	else:
		overlay.queue_free()
		overlay = null

func _on_enable_shader_b_toggled(toggled_on: bool) -> void:
	if toggled_on:
		explosion = load("uid://goh3vkv8vodf").instantiate()
		shader_container.add_child(explosion)
	else:
		explosion.queue_free()
		explosion = null
	
func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()
