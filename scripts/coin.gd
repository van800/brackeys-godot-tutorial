extends Area2D


# Called when a body from layer 2 enters the area
@onready var game_manager: Node = %GameManager
@onready var score: Label = %Score
@onready var animation_player: AnimationPlayer = $AnimationPlayer



func _on_body_entered(body: Node2D) -> void:
	animation_player.play("pick_up")
	game_manager.add_point()
	score.text = "Score :" + str(game_manager.score)
	print("+1 coin")
	
