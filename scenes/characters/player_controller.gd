class_name PlayerController extends CharacterBody2D

@export var move_speed: float = 200.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var is_attacking: bool = false
var is_dead: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	if !is_attacking && !is_dead:
		move_player()

	move_and_slide()


func move_player() -> void:
	var horizontal_dir: float = Input.get_axis("move_left", "move_right")
	var vertical_dir: float = Input.get_axis("move_up", "move_down")
	var direction := Vector2(horizontal_dir, vertical_dir).normalized()
	
	velocity = move_speed * direction
	
	if velocity.x < 0.0:
		animated_sprite_2d.play("move_left")
	
	elif velocity.x > 0.0:
		animated_sprite_2d.play("move_right")
		
	elif velocity.y < 0.0:
		animated_sprite_2d.play("move_up")
		
	elif velocity.y > 0.0:
		animated_sprite_2d.play("move_down")
	else: 
		animated_sprite_2d.stop()
