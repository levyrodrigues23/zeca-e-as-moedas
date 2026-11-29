extends Node2D

# Nave que solta um bichinho a cada vez que o Timer dispara (requisito: instanciar por código).
const ENEMY := preload("res://scenes/enemy.tscn")

func _on_timer_timeout() -> void:
	if get_child_count() >= 5:  # Sprite + Timer + no máximo 3 bichinhos
		return
	var enemy := ENEMY.instantiate()
	enemy.position = Vector2(0, 14)
	add_child(enemy)
