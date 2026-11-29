extends Node2D

const FALL_LIMIT := 300.0

var finished := false

@onready var player: CharacterBody2D = $Player
@onready var info: Label = $HUD/Info
@onready var total_coins: int = $Coins.get_child_count()

func _ready() -> void:
	player.died.connect(_end.bind("Fim de jogo"))
	$Flag.body_entered.connect(func(_body: Node2D) -> void: _end("Você chegou!"))

func _physics_process(_delta: float) -> void:
	info.text = "Moedas: %d/%d   Vidas: %d" % [player.coins, total_coins, player.lives]
	if not finished and player.global_position.y > FALL_LIMIT:
		_end("Caiu!")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()

func _end(text: String) -> void:
	if finished:
		return
	finished = true
	player.controllable = false
	GameOver.reason = text
	GameOver.coins = player.coins
	GameOver.total_coins = total_coins
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")
