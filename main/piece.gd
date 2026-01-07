extends Node3D
class_name Piece

@onready var debug_label: Label3D = $DebugLabel
@onready var mesh: MeshInstance3D = $Mesh
@onready var mesh_material: StandardMaterial3D = mesh.get_active_material(2)  # 0 - felt, 2 - piece

var selected: bool = false
var color: Color

func _ready() -> void:
   name = "Piece " + str(get_tree().get_nodes_in_group("Pieces").size())
   debug_label.text = name + " " + str(position)
   add_to_group("Pieces")
   mesh_material.albedo_color = color

func select():
   if !selected:
      BoardManager.board.display_moves(move_function())
      mesh_material.albedo_color = Global.selection_color
   else:
      mesh_material.albedo_color = color
   selected = !selected

func _on_area_3d_mouse_entered() -> void:
   SignalBus.emit_signal("piece_hovered", self)
   debug_label.show()

func _on_area_3d_mouse_exited() -> void:
   debug_label.hide()

func _on_area_3d_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
   if event.is_action_pressed("left_click"):
      #Util.print(["clicked"], name)
      get_viewport().set_input_as_handled()
      SignalBus.emit_signal("piece_clicked", self)

func move_function() -> Array[Cell]:
   var moves: Array[Cell] = []
   return moves

# TODO finish move functions for each piece

class Pawn extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.pawn

   func move_function():
      var moves: Array[Cell] = []
      return moves

class Knight extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.knight

   func move_function():
      var moves: Array[Cell] = []
      return moves

class Bishop extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.bishop

   func move_function():
      var moves: Array[Cell] = []
      return moves

class Rook extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.rook

   func move_function():
      var moves: Array[Cell] = []
      var current_cell = BoardManager.get_cell(self)
      
      # FIXME get direction loops around the board when passed negatives
      #moves.append_array(BoardManager.get_direction(current_cell, Vector3(1, 0, 0), 8))
      moves.append_array(BoardManager.get_direction(current_cell, Vector3(-1, 0, 0), 8))
      #moves.append_array(BoardManager.get_direction(current_cell, Vector3(0, 0, 1), 8))
      moves.append_array(BoardManager.get_direction(current_cell, Vector3(0, 0, -1), 8))
      return moves

class Queen extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.queen

   func move_function():
      var moves: Array[Cell] = []
      return moves

class King extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.king

   func move_function():
      var moves: Array[Cell] = []
      return moves
