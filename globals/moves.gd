extends Node


var moves: Dictionary = {
   "pawn": {
      "move_dir": [Vector3(1, 0, 0)],
      "range": 1
   }
}

func get_direction(origin: Cell, direction: Vector3, max_range: int) -> Array[Cell]:
   var cells: Array[Cell]
   
   var origin_vector: Vector3 = origin.position / BoardManager.board.cell_size
   var vector: Vector3 = origin_vector
   for i in range(0, max_range):
      vector += direction
      var cell = BoardManager.get_cell_at(vector)
      if BoardManager.get_piece(cell) == null: cells.append(cell)
   return cells
