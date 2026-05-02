extends Node3D


@onready var level = get_parent()#$"../"

var speed = 8

func _process(delta):
	if Global.game_on:
		position.x -= speed*delta
	if position.x < -50:
		level.spawnModule(position.x+(level.amnt*level.offset))
		queue_free()
