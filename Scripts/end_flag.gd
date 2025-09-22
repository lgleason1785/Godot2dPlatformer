# Implementation of end flag class=
# Author: Logan Gleason
extends Area2D

########## INITIALIZE VARIABLES ##########
@export var scene_to_load : PackedScene

########## PRIVATE FUNCTIONS ##########
func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("Player"):
		return
		
	get_tree().change_scene_to_packed(scene_to_load)
