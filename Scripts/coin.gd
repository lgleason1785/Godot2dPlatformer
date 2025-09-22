# Coin class implementation
# Author: Logan Gleason 
extends Area2D

########## INITIALIZE VARIABLES ##########
var rotate_speed : float = 3.0
var bob_height : float = 5.0
var bob_speed : float = 5.0

@onready var start_pos : Vector2 = global_position
@onready var sprite : Sprite2D = $Sprite

########## PRIVATE FUNCTIONS ##########
func _physics_process(delta: float) -> void:
	var time = Time.get_unix_time_from_system()
	
	# Rotate
	sprite.scale.x = sin(time * rotate_speed)
	
	# Bob up and down 
	var y_pos = cos(time * bob_speed) * bob_height
	global_position.y = (start_pos.y - y_pos)
	
########## PUBLIC FUNCTIONS ##########


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("Player"):
		return
		
	body.increase_score(1)
	queue_free()
