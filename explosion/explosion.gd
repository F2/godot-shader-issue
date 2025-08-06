extends Node3D

@onready var explosion_anim: GPUParticles3D = %ExplosionAnim

func _ready() -> void:
	explosion_anim.one_shot = true
	explosion_anim.emitting = true
