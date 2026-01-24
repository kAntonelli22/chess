extends Node
class_name Move

var piece: Piece
var start_position: Vector3
var end_position: Vector3
var taken_piece: Piece

func _init(
   p_piece: Piece,
   p_start_position: Vector3,
   p_end_position: Vector3,
   p_taken_piece: Piece = null
) -> void:
   piece = p_piece
   start_position = p_start_position
   end_position = p_end_position
   taken_piece = p_taken_piece

func _to_string():
   return piece.name + " " + str(start_position) + " --> " + str(end_position)
