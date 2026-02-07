extends Node
@onready var spawnable_bomb: Area2D = %SpawnableBomb
@onready var game: Node2D = $".."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_player_request_bomb(x, y) -> void:
	var newBomb = spawnable_bomb.duplicate()
	newBomb.position = Vector2(x, y)
	newBomb.visible = true
	game.add_child(newBomb)
	newBomb.trigger()
