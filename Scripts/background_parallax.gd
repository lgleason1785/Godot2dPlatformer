# Implement background parallax
# Author: Logan Gleason
extends Node2D

########## INITIALIZE VARIABLES ##########
var parallax : float = 0.7
@onready var player : CharacterBody2D = $"../Player"

########## PRIVATE FUNCTIONS ##########
func _process(delta: float) -> void:
	global_position = player.global_position * parallax
