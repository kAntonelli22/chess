extends Node3D
class_name OrbitCamera

#TODO allow middle mouse camera pan

## camera distance from the pivot point
@export var cam_offset: float = 2.0
## initial position of the camera
@export var initial_rotation: Vector3 = Vector3(2.0, 2.0, 2.0)
## speed that the camera rotates at
@export var rotation_speed: float = 1.0
## speed that the camera zooms in and out at
@export var zoom_speed: float = 1.0
## cameras upper and lower rotation bounds
@export var vertical_bounds: Array[float] = [0.0, -1.0]
## cameras upper and lower zoom bounds
@export var zoom_bounds: Array[float] = [0.0, -1.0]

@onready var camera: Camera3D = $Camera3D
@onready var debug_label: Label = $DebugLabel

func _ready() -> void:
   print(get_parent())
   camera.position.z += cam_offset
   rotation = initial_rotation

func _input(event: InputEvent) -> void:
   if event.is_action_pressed("camera_zoom_in"): camera.position.z += 1 * zoom_speed
   if event.is_action_pressed("camera_zoom_out"): camera.position.z += -1 * zoom_speed
   
   camera.position.z = clampf(camera.position.z, min(zoom_bounds[0], zoom_bounds[1]), max(zoom_bounds[0], zoom_bounds[1]))

func _process(delta: float) -> void:
   if Input.is_action_pressed("camera_left"): rotation.y += -1 * rotation_speed * delta
   if Input.is_action_pressed("camera_right"): rotation.y += 1 * rotation_speed * delta
   if Input.is_action_pressed("camera_up"): rotation.x += -1 * rotation_speed * delta
   if Input.is_action_pressed("camera_down"): rotation.x += 1 * rotation_speed * delta
   
   rotation.x = clampf(
      rotation.x,
      min(vertical_bounds[0], vertical_bounds[1]),
      max(vertical_bounds[0], vertical_bounds[1])
   )
   debug_label.text = "Camera: rotation: " + str(rotation) + " zoom: " + str(camera.position.z)
