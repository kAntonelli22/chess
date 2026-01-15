extends Node3D


func _ready() -> void:
   var moves = Moves.get_direction(BoardManager.board.board_array[3][4], Vector3(-1, 0, 0), 2)
   print(BoardManager.board.board_array[3][4], moves)
   BoardManager.board.display_moves(moves)
   $OrbitCamera.position = $Board.position + Vector3(BoardManager.board.dimensions[0] / 2, 0, BoardManager.board.dimensions[1] / 2)
