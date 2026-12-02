extends Node2D
@export var obstacle_1 : PackedScene
@export var obstacle_2 : PackedScene
@export var obstacle_3 : PackedScene
@export var obstacle_4 : PackedScene
@export var obstacle_5 : PackedScene
@onready var player = $"../Player Character"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var obstacle : PackedScene
	var i : int = randi_range(1,5)
	if i == 1:
		obstacle = obstacle_1
	if i == 2:
		obstacle = obstacle_2
	if i == 3:
		obstacle = obstacle_3
	if i == 4:
		obstacle = obstacle_4
	if i == 5:
		obstacle = obstacle_5
	var inst = obstacle.instantiate()
	add_child(inst)
	inst.connect("body_entered", player._on_area_2d_body_entered)
