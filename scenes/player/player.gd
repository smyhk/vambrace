class_name Player extends CharacterBody2D

@export var move_speed: float = 300.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# Player movement
	var horizontal_dir: float = Input.get_axis("move_left", "move_right")
	var vertical_dir: float = Input.get_axis("move_up", "move_down")
	var direction := Vector2(horizontal_dir, vertical_dir).normalized()
	
	velocity = move_speed * direction
	
	move_and_slide()
