extends Node3D


@onready var coin_label = $CanvasLayer/UI/Panel/Label
@onready var scoe_label = $CanvasLayer/UI/Panel2/scoe_Label

@onready var ui = $CanvasLayer/UI
@onready var lose_menu = $CanvasLayer/lose_menu

@onready var label_3 = $CanvasLayer/lose_menu/Panel/Label3


var score:int = 0

func _physics_process(_delta):
	coin_label.text = str(Global.coins)
	
	if Global.game_on :
		score += 1
		scoe_label.text = str(score)


func _on_player_player_died():
	$CanvasLayer/lose_menu/AudioStreamPlayer.play()
	label_3.text = str(score)
	lose_menu.visible = true
	ui.visible = false


func _on_try_agen_pressed():
	Global.game_on = true
	Global.coins = 0
	get_tree().reload_current_scene()


func _on_exite_pressed():
	get_tree().quit()
