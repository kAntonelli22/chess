extends Node3D
class_name Cell

@onready var tile: CSGBox3D = $Tile
@onready var dot: CSGCylinder3D = $Dot #TODO work on dot code
@onready var debug_label: Label3D = $DebugLabel


var selected: bool = false
var color: Color = Color.WHITE

func _ready() -> void:
   name = "Cell " + str(get_tree().get_nodes_in_group("Cells").size())
   debug_label.text = name + " " + str(position)
   add_to_group("Cells")
   tile.material.albedo_color = color

func select():
   if !selected:
      #Util.print(["selected"], name)
      tile.material.albedo_color = Global.selection_color
   else:
      #Util.print(["deselected"], name)
      tile.material.albedo_color = color
   selected = !selected

func toggle_dot():
   dot.visible = !dot.visible

func _on_area_3d_mouse_entered() -> void:
   SignalBus.emit_signal("cell_hovered", self)
   debug_label.show()

func _on_area_3d_mouse_exited() -> void:
   debug_label.hide()

func _on_area_3d_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
   if event.is_action_pressed("left_click"):
      SignalBus.emit_signal("cell_clicked", self)
