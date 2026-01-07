extends Node3D
class_name Board

@export var dimensions: Array[int] = [8, 8]
@export var cell_size: Vector3 = Vector3(1, 0.1, 1)
@export var colors: Array[Color] = [Color("#eca86e"), Color.BLACK]

var board_array: Array = []
var displayed_moves: Array[Cell] = []
var cell_scene = preload("res://main/cell.tscn")
var piece_scene = preload("res://main/piece.tscn")

func _ready() -> void:
   BoardManager.board = self
   create_board()
   create_piece(Piece.Rook, Vector3(1, 0, 2),  0)
   create_piece(Piece.King, Vector3(1, 0, 3),  0)
   create_piece(Piece.Queen, Vector3(1, 0, 4),  0)
   create_piece(Piece.Pawn, Vector3(1, 0, 5),  0)
   #
   create_piece(Piece.Pawn, Vector3(3, 0, 1),  1)
   create_piece(Piece.Bishop, Vector3(4, 0, 2),  1)
   create_piece(Piece.King, Vector3(3, 0, 4),  1)
   create_piece(Piece.Rook, Vector3(3, 0, 6),  1)

func create_board():
   for i in dimensions[0]:
      var row: Array[Cell] = []
      for j in dimensions[1]:
         var cell = cell_scene.instantiate()
         cell.position = Vector3(i, 0, j)
         cell.color = colors[(j + i) % 2]
         row.append(cell)
         add_child(cell)
         #Util.print(["cell placed at ", cell.position])
      board_array.append(row)

func create_piece(type: GDScript, pos: Vector3, team: int):   # figure out how to set type
   var piece = piece_scene.instantiate()
   piece.set_script(type)
   piece.position = pos
   piece.color = colors[team]
   add_child(piece)
   #Util.print(["piece placed at ", piece.position])
   
func display_moves(moves: Array[Cell]):
   for move in displayed_moves: move.toggle_dot()
   displayed_moves = []
   displayed_moves.append_array(moves)
   for move in displayed_moves: move.toggle_dot()
