class_name Player extends CharacterBody2D

@export var move_speed: float = 100.0
@export var animation_tree: AnimationTree

var input_vector: Vector2 = Vector2.ZERO
var playback: AnimationNodeStateMachinePlayback
var is_attacking: bool = false

func _ready() -> void:
	playback = animation_tree["parameters/playback"]

func _physics_process(delta: float) -> void:
	input_vector = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_vector * move_speed
	
	move_and_slide()
	
	select_animation()
	
	update_animation_parameters()


func select_animation() -> void:
	if velocity == Vector2.ZERO:
		playback.travel("Idle")
	else:
		playback.travel("Walk")


func update_animation_parameters() -> void:
	if input_vector == Vector2.ZERO:
		return
		
	animation_tree["parameters/Idle/blend_position"] = input_vector
	animation_tree["parameters/Walk/blend_position"] = input_vector
