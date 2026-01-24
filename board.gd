extends Node3D
class_name Board

## Dimensions of the board
@export var dimensions: Array[int] = [8, 8]
## Size of each board cell. Should line up with the cells mesh
@export var cell_size: Vector3 = Vector3(1, 0.1, 1)
## Colors used for each board cell
@export var board_colors: Array[Color] = [Color.WHITE, Color.BLACK]
## Colors used for each piece
@export var piece_colors: Array[Color] = [Color("#ECA86EFF"), Color("#3A291BFF")]

# turn variables
var teams: int = 2
var current_team: int = 0
var turn_queue: Array[AI]

var board_array: Array = []
var displayed_moves: Array[Cell] = []
var cell_scene = preload("res://main/cell.tscn")
var piece_scene = preload("res://main/piece.tscn")

var move_history: Array[Move] #TODO implement turn arrays to move history?
var piece_data: Array = [      # standard chess board config
   [Piece.Rook,   Vector3(0, 0, 0), 0],
   [Piece.Knight, Vector3(1, 0, 0), 0],
   [Piece.Bishop, Vector3(2, 0, 0), 0],
   [Piece.King,   Vector3(3, 0, 0), 0],
   [Piece.Queen,  Vector3(4, 0, 0), 0],
   [Piece.Bishop, Vector3(5, 0, 0), 0],
   [Piece.Knight, Vector3(6, 0, 0), 0],
   [Piece.Rook,   Vector3(7, 0, 0), 0],

   # Pawns (white)
   [Piece.Pawn, Vector3(0, 0, 1), 0],
   [Piece.Pawn, Vector3(1, 0, 1), 0],
   [Piece.Pawn, Vector3(2, 0, 1), 0],
   [Piece.Pawn, Vector3(3, 0, 1), 0],
   [Piece.Pawn, Vector3(4, 0, 1), 0],
   [Piece.Pawn, Vector3(5, 0, 1), 0],
   [Piece.Pawn, Vector3(6, 0, 1), 0],
   [Piece.Pawn, Vector3(7, 0, 1), 0],

   # Pawns (black)
   [Piece.Pawn, Vector3(0, 0, 6), 1],
   [Piece.Pawn, Vector3(1, 0, 6), 1],
   [Piece.Pawn, Vector3(2, 0, 6), 1],
   [Piece.Pawn, Vector3(3, 0, 6), 1],
   [Piece.Pawn, Vector3(4, 0, 6), 1],
   [Piece.Pawn, Vector3(5, 0, 6), 1],
   [Piece.Pawn, Vector3(6, 0, 6), 1],
   [Piece.Pawn, Vector3(7, 0, 6), 1],

   [Piece.Rook,   Vector3(0, 0, 7), 1],
   [Piece.Knight, Vector3(1, 0, 7), 1],
   [Piece.Bishop, Vector3(2, 0, 7), 1],
   [Piece.King,   Vector3(3, 0, 7), 1],
   [Piece.Queen,  Vector3(4, 0, 7), 1],
   [Piece.Bishop, Vector3(5, 0, 7), 1],
   [Piece.Knight, Vector3(6, 0, 7), 1],
   [Piece.Rook,   Vector3(7, 0, 7), 1],
]

func _ready() -> void:
   BoardManager.board = self
   for i in dimensions[0]:    # create board cells
      var row: Array[Cell] = []
      for j in dimensions[1]:
         var cell = cell_scene.instantiate()
         cell.position = Vector3(i, 0, j)
         cell.color = board_colors[(j + i) % 2]
         row.append(cell)
         add_child(cell)
      board_array.append(row)
   
   for team in teams:
      #if team == 0: continue  # dont make AI for player team
      var team_ai: AI = AI.new()
      team_ai.team_number = team
      turn_queue.append(team_ai)
   
   for piece in piece_data: create_piece(piece[0], piece[1], piece[2])

func create_piece(type: GDScript, pos: Vector3, team: int):
   var piece = piece_scene.instantiate()
   piece.set_script(type)
   piece.position = pos
   piece.team = team
   piece.color = piece_colors[team]
   add_child(piece)
   turn_queue[team].pieces.append(piece)

func update_board(move: Move):
   pass
   # clear original position
   # add piece to new position

func display_moves(moves: Array[Cell]):
   clear_moves()
   displayed_moves.append_array(moves)
   for move in displayed_moves: move.toggle_dot()

func clear_moves():
   for move in displayed_moves: move.toggle_dot()
   displayed_moves = []
   
func next_turn():
   turn_queue.append(turn_queue.pop_front())
