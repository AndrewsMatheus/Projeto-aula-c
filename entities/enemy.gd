extends StaticBody2D

# Variável de dano
@export var damage := 1

func _ready():
	$AnimatedSprite2D.play('idle')
