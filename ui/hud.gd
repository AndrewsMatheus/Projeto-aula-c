extends CanvasLayer

@onready var health_label = $Control/HealthLabel

func update_health(value: int):
	health_label.text = "Vida: %d" % value

func _ready() -> void:
	$Control/HealthLabel.text = "Vida: 3"
