extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
var HP=100
var Point=0

func _on_moeda_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("pontuação anterior: ", Point)
		Point+=1
		print("pontuação posterior: ", Point)
		get_node("Moeda").queue_free()


func _on_inimigo_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("HP anterior: ", HP)
		HP-=1
		print("HP posterior: ", HP)
