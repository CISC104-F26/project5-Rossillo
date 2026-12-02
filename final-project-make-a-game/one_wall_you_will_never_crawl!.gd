extends StaticBody2D
@export var movement_speed = 200
signal body_entered(body: Node2D)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = position + Vector2(-1,0) * movement_speed * delta


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	body_entered.emit(body)
