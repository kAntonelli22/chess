extends Node

var active_cell: Cell
var selected_cell: Cell
var active_piece: Piece
var selected_piece: Piece

var valid_moves: Array[Cell] = []

var board: Board

func _ready() -> void:
   SignalBus.connect("cell_hovered", _on_cell_hovered)
   SignalBus.connect("cell_clicked", _on_cell_clicked)
   SignalBus.connect("piece_hovered", _on_piece_hovered)
   SignalBus.connect("piece_clicked", _on_piece_clicked)

func _on_cell_hovered(cell: Cell):
   active_cell = cell
   active_piece = get_piece(cell)

func _on_cell_clicked(cell: Cell):
   select(selected_cell, selected_piece)
   selected_cell = cell
   selected_piece = get_piece(cell)
   # TODO if cell dot is visible, move piece, if piece is present
   select(selected_cell, selected_piece)

func _on_piece_hovered(piece: Piece):
   active_cell = get_cell(piece)
   active_piece = piece

func _on_piece_clicked(piece: Piece):
   select(selected_cell, selected_piece)
   selected_cell = get_cell(piece)
   selected_piece = piece
   select(selected_cell, selected_piece)

func select(cell: Cell, piece: Piece):
   #Util.print(["select called on ", cell, " and ", piece])
   if cell: cell.select()
   if piece: piece.select()

# returns the cell the piece is on
func get_cell(piece: Piece) -> Cell:
   for cell in get_tree().get_nodes_in_group("Cells"):
      if cell.position == piece.position:
         return cell
   return null

# returns the piece on the cell
func get_piece(cell: Cell) -> Piece:
   for piece in get_tree().get_nodes_in_group("Pieces"):
      if piece.position == cell.position:
         return piece
   return null

func get_cell_at(pos: Vector3) -> Cell:
   if board.board_array.size() <= pos.x: return null
   if board.board_array[pos.x].size() <= pos.z: return null
   return board.board_array[pos.x][pos.z]

# moves the position of a piece on the game board <i>
func move_piece(piece: Piece, destination: Cell) -> void:
   pass

# checks if a piece can move to a destination cell <i>
func check_move(piece: Piece, destination: Cell) -> bool:
   return false

# gets all valid moves a piece can make from a cell <i>
func get_valid_moves(piece: Piece, cell: Cell) -> Array[Cell]:
   return []


# gets all unoccupied cells in the provided direction from the origin cell up to the max range
func get_direction(origin: Cell, direction: Vector3, max_range: int) -> Array[Cell]:
   var cells: Array[Cell]
   Util.print(["\nstart get_direction"])
   var origin_vector: Vector3 = origin.position / BoardManager.board.cell_size
   var vector: Vector3 = origin_vector
   for i in range(0, max_range - 1):
      vector += direction
      Util.print([vector])
      var cell = BoardManager.get_cell_at(vector)
      if cell == null: break
      Util.print([cell.name])
      if BoardManager.get_piece(cell) == null: cells.append(cell)
   #Util.print([cells])
   Util.print(["end get_direction"])
   return cells
