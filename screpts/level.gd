extends Node3D

@export var pices:Array[PackedScene] 


var amnt = 12

var rng = RandomNumberGenerator.new()

var offset = 43

func _ready():
	for i in amnt :
		spawnModule(i*offset)


# الفنكشن المسؤولة عن إنشاء قطع جديدة
func spawnModule(n):
	rng.randomize()
	var num = rng.randi_range(0,pices.size()-1)
	var instance = pices[num].instantiate()
	instance.position.x = n
	add_child(instance)
