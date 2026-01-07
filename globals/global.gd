extends Node

var selection_color: Color = Color.DARK_BLUE

var pawn: Mesh = preload("res://main/meshes/Pawn.res")
var knight: Mesh = preload("res://main/meshes/Knight.res")
var bishop: Mesh = preload("res://main/meshes/Bishop.res")
var rook: Mesh = preload("res://main/meshes/Rook.res")
var queen: Mesh = preload("res://main/meshes/Queen.res")
var king: Mesh = preload("res://main/meshes/King.res")

func _ready() -> void:
   SignalBus.connect("quit", quit)

func quit():
   get_tree().quit()
