extends Node3D
class_name Board

## Dimensions of the board
@export var dimensions: Array[int] = [8, 8]
## Size of each board cell. Should line up with the cells mesh
@export var cell_size: Vector3 = Vector3(1, 0.1, 1)
## Colors to use for cells and pieces
@export var board_colors: Array[Color] = [Color.WHITE, Color.BLACK]
@export var piece_colors: Array[Color] = [Color("#ECA86EFF"), Color("#3A291BFF")]

var board_array: Array = []
var displayed_moves: Array[Cell] = []
var cell_scene = preload("res://main/cell.tscn")
var piece_scene = preload("res://main/piece.tscn")

func _ready() -> void:
   BoardManager.board = self
   create_board()
   #for piece_data in board_layout: #TODO read in json board and piece layouts
      #create_piece(piece_data["piece"], piece_data["position"], piece_data["team"])
   create_piece(Piece.Rook, Vector3(0, 0, 0),  0)
   create_piece(Piece.Knight, Vector3(1, 0, 0),  0)
   create_piece(Piece.Bishop, Vector3(2, 0, 0),  0)
   create_piece(Piece.King, Vector3(3, 0, 0),  0)
   create_piece(Piece.Queen, Vector3(4, 0, 0),  0)
   create_piece(Piece.Bishop, Vector3(5, 0, 0),  0)
   create_piece(Piece.Knight, Vector3(6, 0, 0),  0)
   create_piece(Piece.Rook, Vector3(7, 0, 0),  0)
   
   create_piece(Piece.Pawn, Vector3(0, 0, 1),  0)
   create_piece(Piece.Pawn, Vector3(1, 0, 1),  0)
   create_piece(Piece.Pawn, Vector3(2, 0, 1),  0)
   create_piece(Piece.Pawn, Vector3(3, 0, 1),  0)
   create_piece(Piece.Pawn, Vector3(4, 0, 1),  0)
   create_piece(Piece.Pawn, Vector3(5, 0, 1),  0)
   create_piece(Piece.Pawn, Vector3(6, 0, 1),  0)
   create_piece(Piece.Pawn, Vector3(7, 0, 1),  0)
   #
   create_piece(Piece.Bishop, Vector3(4, 0, 2),  1)
   create_piece(Piece.King, Vector3(3, 0, 4),  1)
   create_piece(Piece.Queen, Vector3(2, 0, 3),  1)
   create_piece(Piece.Rook, Vector3(3, 0, 6),  1)
   create_piece(Piece.Pawn, Vector3(3, 0, 5),  1)

func create_board():
   for i in dimensions[0]:
      var row: Array[Cell] = []
      for j in dimensions[1]:
         var cell = cell_scene.instantiate()
         cell.position = Vector3(i, 0, j)
         cell.color = board_colors[(j + i) % 2]
         row.append(cell)
         add_child(cell)
         #Util.print(["cell placed at ", cell.position])
      board_array.append(row)

func create_piece(type: GDScript, pos: Vector3, team: int):   # figure out how to set type
   var piece = piece_scene.instantiate()
   piece.set_script(type)
   piece.position = pos
   piece.team = team
   piece.color = piece_colors[team]
   add_child(piece)
   #Util.print(["piece placed at ", piece.position])
   
func display_moves(moves: Array[Cell]):
   clear_moves()
   displayed_moves.append_array(moves)
   for move in displayed_moves: move.toggle_dot()

func clear_moves():
   for move in displayed_moves: move.toggle_dot()
   displayed_moves = []
