extends Node3D


func _ready() -> void:
   $OrbitCamera.position = $Board.position + Vector3(BoardManager.board.dimensions[0] / 2, 0, BoardManager.board.dimensions[1] / 2)
