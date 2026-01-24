extends Node

var active_cell: Cell
var selected_cell: Cell
var active_piece: Piece
var selected_piece: Piece

var valid_moves: Array[Cell] = []

var board: Board

#FIXME change board array implementation to be used for move validation

func _ready() -> void:
   SignalBus.connect("cell_hovered", _on_cell_hovered)
   SignalBus.connect("cell_clicked", _on_cell_clicked)
   SignalBus.connect("piece_hovered", _on_piece_hovered)
   SignalBus.connect("piece_clicked", _on_piece_clicked)

func _on_cell_hovered(cell: Cell):
   active_cell = cell
   active_piece = get_piece(cell)

func _on_cell_clicked(cell: Cell):
   var next_piece: Piece = get_piece(cell)
   if selected_piece != null and check_move(selected_piece, cell):
      move_piece(selected_piece, cell)
      if next_piece != null: destroy(next_piece)
      select(selected_cell, selected_piece)
      selected_cell = null
      selected_piece = null
      board.clear_moves()
      return
   select(selected_cell, selected_piece)
   selected_cell = cell
   selected_piece = next_piece
   select(selected_cell, selected_piece)

func _on_piece_hovered(piece: Piece):
   active_cell = get_cell(piece)
   active_piece = piece

func _on_piece_clicked(piece: Piece):
   var next_cell: Cell = get_cell(piece)
   if selected_piece != null and check_move(selected_piece, get_cell(piece)):
      move_piece(selected_piece, next_cell)
      destroy(piece)
      select(selected_cell, selected_piece)
      selected_cell = null
      selected_piece = null
      board.clear_moves()
      return
   select(selected_cell, selected_piece)
   selected_cell = get_cell(piece)
   selected_piece = piece
   select(selected_cell, selected_piece)

# calls the select function on the provided cell and piece
func select(cell: Cell, piece: Piece):
   board.clear_moves()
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

# gets the cell at the provided position
func get_cell_at(pos: Vector3) -> Cell:
   if board.board_array.size() <= pos.x: return null
   if board.board_array[pos.x].size() <= pos.z: return null
   return board.board_array[pos.x][pos.z]

# moves the position of a piece on the game board
func move_piece(piece: Piece, destination: Cell) -> void:
   var move = Move.new(piece, piece.position, destination.position)
   board.move_history.append(move)
   #print(board.move_history)
   #FIXME move call of destroy function to move function
   piece.position = destination.position
   piece.move()
   board.next_turn()

# checks if a piece can move to a destination cell
func check_move(piece: Piece, destination: Cell) -> bool:
   if board.turn_queue[0].team_number != piece.team: return false
   valid_moves = piece.move_function()
   for cell in valid_moves:
      if destination == cell:
         return true
   return false

# gets all unoccupied cells in the provided direction from the origin cell up to the max range
func get_direction(piece: Piece, origin: Cell, direction: Vector3, max_range: int) -> Array[Cell]:
   var cells: Array[Cell]
   var origin_vector: Vector3 = origin.position / board.cell_size
   var vector: Vector3 = origin_vector
   
   for i in range(0, max_range):
      vector += direction
      if vector.abs() != vector: break
      var cell: Cell = get_cell_at(vector)
      if cell == null: break
      var colliding_piece: Piece = get_piece(cell)
      if colliding_piece != null and colliding_piece.team == piece.team: break
      #TODO check for king in check
      cells.append(cell)
      
      if get_piece(cell) != null and not piece.custom_move_logic.get("pass_through"): break
   return cells

# removes the provided piece
func destroy(piece: Piece):
   #TODO freeze piece and move it off of the board?
   piece.queue_free()
