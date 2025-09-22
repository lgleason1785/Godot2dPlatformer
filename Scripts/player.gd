# Player Class Implementation
# Author: Logan Gleason
extends CharacterBody2D

########## INITIALIZE VARIABLES ##########
@export var move_speed : float = 100.0
@export var acceleration : float = 50.0
@export var braking : float = 20.0
@export var gravity : float = 500.0
@export var jump_force : float = 200.0
@export var health : int = 3

var move_input : float

@onready var sprite : Sprite2D = $Sprite
@onready var animation : AnimationPlayer = $AnimationPlayer
@onready var audio : AudioStreamPlayer2D = $AudioStreamPlayer2D

signal OnUpdateHealth (health : int)
signal OnUpdateScore (score : int)

var take_damage_sfx : AudioStream = preload("res://Audio/take_damage.wav")
var coin_collect_sfx : AudioStream = preload("res://Audio/coin.wav")

########## PRIVATE FUNCTIONS ##########
func _physics_process(delta: float) -> void:
	# Enable gravity
	if not is_on_floor():
		velocity.y += gravity * delta
		
	# Get move input
	move_input = Input.get_axis("move_left", "move_right")
	
	# Movement handler
	if move_input != 0:
		velocity.x = lerp(velocity.x, (move_input * move_speed), (acceleration * delta))
	else:
		velocity.x = lerp(velocity.x, 0.0, (braking * delta))
	# Movement 
	velocity.x = move_input * move_speed
	
	# Jumping
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y -= jump_force
	
	move_and_slide()

func _process(delta: float) -> void:
	# Flip character sprite to face movement direction
	if velocity.x != 0:
		sprite.flip_h = velocity.x > 0
		
	# Manage animations
	_manage_animation()
	
	# Manage falling
	if global_position.y > 200:
		game_over()
	
func _manage_animation():
	# Handle jump animation
	if not is_on_floor():
		animation.play("jump_animation")
	elif move_input != 0:
		animation.play("move_animation")
	else:
		animation.play("idle_animation")
		
func _damage_flash():
	sprite.modulate = Color.RED
	await get_tree().create_timer(0.05).timeout
	sprite.modulate = Color.WHITE

########### PUBLIC FUNCTIONS ##########
func take_damage(amount : int):
	health -= amount
	OnUpdateHealth.emit(health)
	_damage_flash()
	play_sound(take_damage_sfx)
	
	if health <= 0:
		call_deferred("game_over")
		
func game_over():
	get_tree().change_scene_to_file("res://Scenes/level1.tscn")
	
func increase_score(amount : int):
	PlayerStats.score += amount
	OnUpdateScore.emit(PlayerStats.score)
	play_sound(coin_collect_sfx)

func play_sound(sound : AudioStream):
	audio.stream = sound
	audio.play()
