extends PixelOverShaderLayerManager

 PixelOverShader3DLayerManager

 camera_updated

 db2 = DbLayer.new ()

 input_render_msaa: = InputSelectData.new ('render_msaa', db2)

 input_camera_projection: = InputSelectData.new ('camera_projection', db2)
 input_camera_fov: = InputNumberData.new ('camera_fov', db2)
 input_camera_rotation_3d: = InputVec3Data.new ('camera_rotation_3d', db2)

 input_environment_ambient_color: = InputColorData.new ('environment_ambient_color', db2)
 input_environment_ambient_intensity: = InputNumberData.new ('environment_ambient_intensity', db2)

 input_environment_light: = InputBoolData.new ('environment_light', db2)
 input_environment_light_color: = InputColorData.new ('environment_light_color', db2)
 input_environment_light_intensity: = InputNumberData.new ('environment_light_intensity', db2)
 input_environment_light_rotation: = InputVec3Data.new ('environment_light_rotation', db2)

 input_buffer_depth_auto: = InputBoolData.new ('buffer_depth_auto', db2)
 input_buffer_depth_min: = InputNumberData.new ('buffer_depth_min', db2)
 input_buffer_depth_max: = InputNumberData.new ('buffer_depth_max', db2)

 auto_rotate_value: = Vector3.ZERO

 get_rot2d_from_camera () -> Vector2:
 ! get_camera_3d ():
  Vector2.ZERO
 rot: = Vector2.ZERO
 basis = get_camera_3d ().global_transform.basis
 .x = - basis.get_rotation_quaternion ().get_euler ().y
 .y = - basis.get_rotation_quaternion ().get_euler ().x
 rot

 rot2d_camera_basis (rot: Vector2) -> Basis:
 basis = Basis ()
 axis = Vector3 (1, 0, 0)
 = basis.rotated (axis, - rot.y)
 = Vector3 (0, 1, 0)
 = basis.rotated (axis, - rot.x)

 basis

 get_camera_3d () -> Camera3D:
 po_node and po_node.is_inside_tree ():
  po_node.camera
 None

 func is_2d ():
 False

 set_buffer_depth_auto (value):
 ()
 .visible = ! value
 .visible = ! value

 set_buffer_depth_min (value):
 ()

 set_buffer_depth_max (value):
 ()

 _update_node_buffer ():
 ! po_node:
  
 .update_buffer (input_buffer_depth_auto.get_value (), input_buffer_depth_min.get_value (), input_buffer_depth_max.get_value ())

 set_render_msaa (value: int):
 po_node:
  .set_render_msaa (value)

 set_environment_ambient_color (value: Color):
 po_node:
  .set_ambient_color (value)

 set_environment_ambient_intensity (value: float):
 po_node:
  .set_ambient_intensity (value)

 set_environment_light (value: bool):
 po_node:
  .set_light (value)

 set_environment_light_color (value: Color):
 po_node:
  .set_light_color (value)

 set_environment_light_intensity (value: float):
 po_node:
  .set_light_intensity (value)

 set_environment_light_rotation (value: Vector3):
 po_node:
  .set_light_rotation (value)

 set_camera_projection (new_value: int):
 .visible = new_value == 0
 po_node:
  .set_camera_projection (new_value)

 update_camera_transform (camera: Camera3D):
 po_node:
  .update_camera_transform (camera)

 set_camera_fov (new_value: float):
 po_node:
  .update_fov (new_value)

 set_camera_rotation_3d (new_value: Vector3):
 po_node:
  .set_camera_rotation (new_value + auto_rotate_value)

  has_active_camera ():
   (active_camera)

 get_axes_3d () -> Dictionary:
 ! is_instance_valid (po_node):
  super ()
 t: Transform3D = po_node.layer_3dposition.global_transform.orthonormalized ()
 x: Vector3 = t * (Vector3.RIGHT)
 y: Vector3 = t * (Vector3.UP)
 z: Vector3 = t * (Vector3.BACK)
 {'origin': t.origin, 'x': x, 'y': y, 'z': z}

 get_global_transform () -> Transform3D:
 get_transform ()

 get_transform () -> Transform3D:
 get_camera_3d ().get_parent ().transform if get_camera_3d () else Transform3D.IDENTITY


 init ():
 .resync ()
 .resync ()
 .resync ()
 .resync ()
 .resync ()
 .resync ()
 .resync ()
 .resync ()
 .resync ()

 get_position_on_canvas () -> Vector2:
 ! po_node:
  Vector2.ZERO
 ! po_node.layer_3dposition:
  Vector2.ZERO
 PixelOverGeometry3D.get_unprojected (get_camera_3d (), po_node.layer_3dposition.position)

 get_global_position () -> Vector2:
 po_node:
  get_position_on_canvas () + po_node.get_canvas_position ()
 Vector2.ZERO

 set_global_rotation_3d (value: Vector3):
 (value)

 set_rotation_3d (value: Vector3, animated: = False):
 ! animated:
  .request_set_value (value)
  
 old_basis: Basis = get_camera_3d ().global_transform.basis
 target_basis: = Basis.from_euler (Global.deg2radvec3 (value))
 tween = get_tree ().create_tween ()
 .tween_method (Callable (self, 'set_global_basis'), old_basis, target_basis, 0.1)

 set_global_basis (value: Basis):

 current: Vector3 = input_camera_rotation_3d.get_value () + auto_rotate_value
 (PixelOverGeometry3D.get_euler_closest (value, current) - auto_rotate_value)





 get_view_camera3d () -> PixelOverCamera3DManager:
 has_active_camera () and active_camera is PixelOverCamera3DManager and ! active_camera.is_deleted ():
  active_camera
 None


 get_view_rotation_3d () -> Vector3:
 cam: = get_view_camera3d ()
 cam and get_camera_3d ():
  Global.rad2degvec3 (get_camera_3d ().global_transform.basis.orthonormalized ().get_euler ())
 input_camera_rotation_3d.get_value ()


 set_view_rotation_3d (value: Vector3, animated: = False):
 ! get_view_camera3d ():
  (value, animated)
  
 target: = Basis.from_euler (Global.deg2radvec3 (value))
 ! animated or ! get_camera_3d ():
  (target)
  
 tween = get_tree ().create_tween ()
 .tween_method (set_view_basis, get_camera_3d ().global_transform.basis.orthonormalized (), target, 0.1)


 set_view_basis (value: Basis):
 cam: = get_view_camera3d ()
 ! cam:
  (value)
  

 c: = get_camera_3d ()
 .orbit_to_basis (value, c.position.z if c else 0.0)


 get_view_projection_input () -> InputSelectData:
 cam: = get_view_camera3d ()
 cam.input_camera3d_projection if cam else input_camera_projection



 _init ():
 ()
 

 _before_ready ():
 = tr ('Layer')
 = 'shader3dlayer'
 = Global.pixelover_3d_icon

 _ready ():
 ._ready ()
 .allowed_object_types = ['pixel_over_camera3d_manager']
 .main_type = 'camera3d'
 ('pixel_over_shader_3d_layer_manager')
 ().po_project_settings_manager.input_3d_meter_scale.connect ('value_changed', Callable (self, '_meter_scale_value_changed'))


 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 = super.create_transform_tool (main_node, selected)
 transform_tooltip:
  transform_tooltip
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_visual_3d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self

 transform_tooltip

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_shader_3d_layer.tscn').instantiate ()
 .connect ('layer_size_changed', Callable (self, 'po_node_size_changed'))
 .connect ('camera_updated', Callable (self, '_po_node_camera_updated'))
 .connect ('layer_viewports_updated', Callable (self, 'po_node_viewports_updated'))
 ()
 po_node

 _meter_scale_value_changed (_v = None):
 .pixel_size = 1.0 / get_project_node ().po_project_settings_manager.input_3d_meter_scale.get_value ()

 active_camera:
  .call_deferred ()



 _apply_camera_to_po_node (camera) -> void:
 ! is_instance_valid (po_node) or ! po_node.is_node_ready ():
  
 data = None
 camera is PixelOverCamera3DManager and project_node:
  = camera.get_view_data ()
  .frame_rect = project_node.get_camera_frame_rect ()
  auto_rotate_value != Vector3.ZERO:
   .transform = orbit_view (data.transform, auto_rotate_value)
 .set_view_camera3d (data)




 func orbit_view (rel: Transform3D, auto: Vector3) -> Transform3D:
 e0: Vector3 = rel.basis.orthonormalized ().get_euler ()
 orbit: = Basis.from_euler (e0 + auto * PI / 180.0) * Basis.from_euler (e0).inverse ()
 Transform3D (orbit, Vector3.ZERO) * rel


 _po_node_camera_updated ():
 .emit ()