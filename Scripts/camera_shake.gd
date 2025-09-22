# Implement camera shake when damage is taken
# Author: Logan Gleason
extends Camera2D

########## INITIALIZE VARIABLES ##########
var intensity : float = 0.0

######### PRIVATE FUNCTIONS ##########
func _ready() -> void:
	get_parent().OnUpdateHealth.connect(_damage_shake)

func _damage_shake(health: int):
	intensity = 3.0
	
func _process(delta: float) -> void:
	if intensity > 0:
		intensity = lerpf(intensity, 0, (delta * 10))
		offset = _get_random_offset()
	
func _get_random_offset() -> Vector2:
	var x = randf_range(-intensity, intensity)
	var y = randf_range(-intensity, intensity)
	return Vector2(x, y)
