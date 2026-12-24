class_name Player extends CharacterBody2D

@export var move_speed: float = 200.0
@export var animation_tree: AnimationTree

var input_vector: Vector2 = Vector2.ZERO
var playback: AnimationNodeStateMachinePlayback
var is_attacking: bool = false

func _ready() -> void:
	playback = animation_tree["parameters/playback"]


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("attack"):
		attack()


func _physics_process(delta: float) -> void:
	if !is_attacking:
		move_player()
	
	select_animation()
	
	update_animation_parameters()
	
	move_and_slide()


func attack() -> void:
	print("attacking")
	is_attacking = Input.is_action_pressed("attack")
	
	await get_tree().create_timer(0.2).timeout
	is_attacking = false


func move_player() -> void:
	input_vector = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_vector * move_speed


func select_animation() -> void:
	if velocity == Vector2.ZERO:
		playback.travel("Idle")
	else:
		playback.travel("Walk")
	
	if is_attacking:
		playback.travel("Attack")


func update_animation_parameters() -> void:
	if input_vector == Vector2.ZERO:
		return
	
	animation_tree["parameters/Idle/blend_position"] = input_vector
	animation_tree["parameters/Walk/blend_position"] = input_vector
	animation_tree["parameters/Attack/blend_position"] = input_vector
