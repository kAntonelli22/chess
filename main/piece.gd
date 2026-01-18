extends Node3D
class_name Piece

#TODO find a better way to get valid moves

@onready var debug_label: Label3D = $DebugLabel
@onready var mesh: MeshInstance3D = $Mesh
@onready var mesh_material: StandardMaterial3D = mesh.get_active_material(2)

var selected: bool = false
var color: Color
var team: int

var custom_move_logic: Dictionary[String, bool] = {}

func _ready() -> void:
   name = "Piece " + str(get_tree().get_nodes_in_group("Pieces").size())
   debug_label.text = name + " " + str(position)
   add_to_group("Pieces")
   mesh_material.albedo_color = color

func select():
   if !selected:
      #Util.print(["selected"], name)
      BoardManager.board.display_moves(move_function())
      mesh_material.albedo_color = Global.selection_color
   else:
      #Util.print(["deselected"], name)
      mesh_material.albedo_color = color
   selected = !selected

func _on_area_3d_mouse_entered() -> void:
   SignalBus.emit_signal("piece_hovered", self)
   debug_label.show()

func _on_area_3d_mouse_exited() -> void:
   debug_label.hide()

func _on_area_3d_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
   if event.is_action_pressed("left_click"):
      #get_viewport().set_input_as_handled() # not necessary?
      SignalBus.emit_signal("piece_clicked", self)

func move_function() -> Array[Cell]:
   var moves: Array[Cell] = []
   return moves

# TODO add special and directional moves to pawn

class Pawn extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.pawn

   func move_function() -> Array[Cell]:
      var moves: Array[Cell] = []
      var current_cell = BoardManager.get_cell(self)
      
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(0, 0, 1), 1))
      return moves

class Knight extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.knight

   func move_function() -> Array[Cell]:
      var moves: Array[Cell] = []
      var current_cell = BoardManager.get_cell(self)
      
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(2, 0, 1), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(2, 0, -1), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-2, 0, 1), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-2, 0, -1), 1))
      
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, 2), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, -2), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, 2), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, -2), 1))
      return moves

class Bishop extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.bishop

   func move_function() -> Array[Cell]:
      var moves: Array[Cell] = []
      var current_cell = BoardManager.get_cell(self)
      
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, 1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, -1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, 1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, -1), 8))
      return moves

class Rook extends Piece:
   
   func _ready() -> void:
      super()
      mesh.mesh = Global.rook

   func move_function() -> Array[Cell]:
      var moves: Array[Cell] = []
      var current_cell = BoardManager.get_cell(self)
      
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, 0), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, 0), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(0, 0, 1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(0, 0, -1), 8))
      return moves

class Queen extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.queen
      custom_move_logic = {"pass_through": true}

   func move_function() -> Array[Cell]:
      var moves: Array[Cell] = []
      var current_cell = BoardManager.get_cell(self)
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, 0), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, 0), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(0, 0, 1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(0, 0, -1), 8))
      
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, 1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, -1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, 1), 8))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, -1), 8))
      return moves

class King extends Piece:
   func _ready() -> void:
      super()
      mesh.mesh = Global.king

   func move_function() -> Array[Cell]:
      var moves: Array[Cell] = []
      var current_cell = BoardManager.get_cell(self)
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, 0), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, 0), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(0, 0, 1), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(0, 0, -1), 1))
      
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, 1), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(1, 0, -1), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, 1), 1))
      moves.append_array(BoardManager.get_direction(self, current_cell, Vector3(-1, 0, -1), 1))
      return moves
