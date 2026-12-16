extends Node2D

@onready var PlrName : Label = $"../PlrName"

@onready var HP : float = 25
@onready var MaxHP : float = 25

@onready var barBottom: Polygon2D = $"."
@onready var barTop: Polygon2D = $HPBarTop
@onready var HPText: Label = $HPText


func _ready() -> void:
	barTop.scale = Vector2(HP / MaxHP, 1)
	HPText.text = "%d/%d" % [HP, MaxHP]
