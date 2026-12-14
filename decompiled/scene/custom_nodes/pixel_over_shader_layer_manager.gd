class_name PixelOverShaderLayerManager extends PixelOverNodeManager

 layer_size_changed ()
 layer_viewports_updated ()

 db = DbLayer.new ()

 input_layer_draw: = InputResImgData.new ('layer_draw', db)
 input_layer_draw_zlayer: = InputNumberData.new ('layer_draw_zlayer', db)
 input_object_opacity: = InputNumberData.new ('object_opacity')
 input_object_zlayer: = InputNumberData.new ('object_zlayer')
 input_layer_clipping_mask: = InputBoolData.new ('layer_clipping_mask', db)
 input_layer_clipping_mask_invert: = InputBoolData.new ('layer_clipping_mask_invert', db)
 input_layer_camera: = InputObjectData.new ('layer_camera', db)


 active_camera: PixelOverNodeManager

 assigned_camera: PixelOverNodeManager

 get_parent_layer () -> PixelOverShaderLayerManager:
 parent: = get_parent ()
 parent is PixelOverNodeManager:
  parent.get_layer () as PixelOverShaderLayerManager
 None


 get_effective_camera ():

 ! project_node or ! project_node.is_camera_result ():
  None
 get_assigned_camera ()



 get_assigned_camera ():
 cam = input_layer_camera.get_value ()
 is_instance_valid (cam) and ! cam.is_deleted () and input_layer_camera.is_allowed_object (cam):
  _get_export_pass_camera (cam)
 p: = get_parent_layer ()
 p and (p is PixelOverShader3DLayerManager) == (self is PixelOverShader3DLayerManager):
  _get_export_pass_camera (p.get_assigned_camera ())
 None



 _get_export_pass_camera (cam):
 cam == None or ! project_node:
  cam
 exporter = project_node.get ('po_exporter')
 ! is_instance_valid (exporter):
  cam
 pass_camera = exporter.camera_pass
 ! is_instance_valid (pass_camera) or pass_camera.is_deleted ():
  cam
 cam in exporter.camera_pass_cameras and input_layer_camera.is_allowed_object (pass_camera):
  pass_camera
 cam

 apply_camera () -> void:
 (get_assigned_camera ())
 (get_effective_camera ())
 (active_camera)
 ()
 (self)


 _refresh_camera_view () -> void:
 is_deleted () or ! is_instance_valid (po_node) or ! po_node.is_node_ready ():
  
 (get_assigned_camera ())
 (get_effective_camera ())
 (active_camera)
 ()


 _set_active_camera (camera) -> void:
 camera == active_camera:
  
 old = active_camera
 = camera
 (old)
 (active_camera)


 _set_assigned_camera (camera) -> void:
 camera == assigned_camera:
  
 old = assigned_camera
 = camera
 (old)
 (assigned_camera)

 _update_camera_tool_visibility (camera) -> void:
 is_instance_valid (camera):
  .update_transform_tool_visibility ()


 _delete_rec ():
 ()
 (active_camera)
 (assigned_camera)

 _undelete ():
 ()
 (active_camera)
 (assigned_camera)

 has_active_camera () -> bool:
 is_instance_valid (active_camera)




 _apply_parent_view_compensation () -> void:
 ! is_instance_valid (po_node) or ! po_node.is_node_ready ():
  
 p: = get_parent_layer ()
 p and is_instance_valid (p.po_node) and p.po_node.has_view_transform ():
  .set_parent_view_compensation (p.po_node.get_view_transform ().affine_inverse () * po_node.get_raw_view_transform ())
 :
  .set_parent_view_compensation (Transform2D.IDENTITY)


 func apply_camera_to_sub_layers (node: Node) -> void:
 child in node.get_children ():
  child is PixelOverShaderLayerManager:
   .apply_camera ()
  child is PixelOverNodeManager:
   (child)


 _apply_camera_to_po_node (_camera) -> void:
 

 set_layer_camera (_value) -> void:
 ()


 get_global_transform_2d () -> Transform2D:
 Transform2D.IDENTITY

 set_layer_draw (value):
 ! po_node:
  
 .get_node ('%draw').texture = input_layer_draw.get_texture ()
 ()
 ()

 get_position_on_canvas () -> Vector2:
 po_node:
  - po_node.get_canvas_position ()
 Vector2.ZERO

 get_po_node_child_cont () -> Node:
 is_instance_valid (po_node):
  po_node._layer_position ()
 po_node

 get_size () -> Vector2:
 po_node:
  po_node.viewport.size
 Vector2.ZERO

 get_layer ():
 self

 get_global_rect () -> Rect2:
 new_rect: Rect2 = Rect2 (Vector2.ZERO, Vector2.ZERO)
 i: = 0
 node in get_po_children_recursive ():
  node.is_visible ():
   i == 0:
    = node.get_global_rect ()
   :
    = new_rect.merge (node.get_global_rect ())
   += 1
 new_rect



 _init ():
 ()
 

 _before_ready ():
 = tr ('Layer')
 = 'shaderlayer'
 = Global.pixelover_icon

 _ready ():
 ._ready ()
 .visible = False
 ('pixel_over_layer_manager')
 ('pixel_over_shader_layer_manager')

 get_viewport_data (view: Global.View, with_opacity: bool = False) -> Image:
 po_node:
  vp = po_node.viewport_indexed
  view:
   .View.NO_EFFECTS:
    = po_node.viewport
   .View.NORMAL_BUFFER:
    = po_node.viewport_buffer_indexed
   .View.DEPTH_BUFFER:
    = po_node.viewport_depth_buffer_indexed
  ! input_object_visible.get_value () and with_opacity:
   img: Image = Image.create_empty (vp.get_size ().x, vp.get_size ().y, False, Image.FORMAT_RGBA8)
   img

  img: Image = vp.get_texture ().get_image ()

  o: float = input_object_opacity.get_value () / 100
  (view == Global.View.NO_EFFECTS and po_node.sprite_result.material.get_shader_parameter ('sub_layer_count')) or ! po_node.enable_shaders:
   mat: ShaderMaterial = po_node.sprite_result.material.duplicate ()
   .set_shader_parameter ('compare', False)
   .set_shader_parameter ('left', view)
   .set_shader_parameter ('opacity', o if with_opacity else 1.0)
   Global.po_image.generate_image_with_shader_synchrone (img, mat)
  img.detect_alpha () == Image.ALPHA_BLEND:
   .po_image.fix_transparent_viewport (img)
  o < 1 and with_opacity and (! view in [Global.View.NORMAL_BUFFER, Global.View.DEPTH_BUFFER] or o == 0.0):
   .po_image.multiply_alpha (img, o)
  img
 None

 get_viewport_palette (view: Global.View) -> PackedColorArray:
 view != Global.View.PREVIEW:
  []
 ! input_shader_enable.get_value ():
  []
 shader = input_shader_manager.get_value ()
 ! shader:
  []
 shader.input_shader_indexed.get_value ():
  shader.input_shader_palette.has_animation_track_with_key ():
   []
  shader.input_shader_match.get_value ():
   shader.input_shader_match_palette.has_animation_track_with_key ():
    []
   shader.input_shader_match_palette.get_palette_colors ()
  shader.input_shader_palette.get_palette_colors ()
 []

 can_be_brother (po_node_brother: PixelOverNodeManager) -> bool:
 super.can_be_brother (po_node_brother) and ! po_node_brother.is_in_group ('pixel_over_canvas_manager')

 can_be_parent (new_parent: PixelOverNodeManager):
 ! super.can_be_parent (new_parent):
  False
 new_parent.is_in_group ('pixel_over_layer_manager'):
  True
 new_parent.is_in_group ('pixel_over_canvas_manager')

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 main_node:
  main_node.tool_selected == Global.TOOL.draw:
   tmp = load ('res://scene/editor/tool/transform_tool_drawing.tscn').instantiate ()
   .main_node = main_node
   .linked_po_node = self
   tmp
 None

 set_layer_clipping_mask (value: bool):
 .visible = False
 .toggle_alert = False






 valid: = False
 value:
  .toggle_alert = ! get_parent ().is_in_group ('pixel_over_layer_manager')
  ! get_parent ().is_in_group ('pixel_over_layer_manager'):
   .emit (None, 0)
  :
   .visible = True
   = value
 po_node and po_node.sprite_result:
  n in [po_node, po_node.sprite_result]:
   .set_visibility_layer_bit (0, ! valid)
   .set_visibility_layer_bit (19, valid)
  .sprite_result.material.set_shader_parameter ('clipping_mask', valid)
  .update_all_viewports ()

 set_layer_clipping_mask_invert (value: bool):
 po_node:
  .sprite_result.material.set_shader_parameter ('clipping_mask_invert', value)
  .update_all_viewports ()

 _enter_tree ():
 ()
 .resync ()

 ()


 _resync_view_with_canvas ():
 ()

 set_object_opacity (value: float):
 po_node:
  .set_opacity (value / 100.0)

 set_object_zlayer (value: int):
 po_node:
  .z_index = value

 set_layer_draw_zlayer (value: int):
 po_node and po_node.get_node ('%draw'):
  .get_node ('%draw').z_index = value
  ()

 po_node_size_changed ():
 .emit ()

 po_node_viewports_updated ():
 .emit ()


 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_shader_layer.tscn').instantiate ()
 .connect ('layer_size_changed', Callable (self, 'po_node_size_changed'))
 .connect ('layer_viewports_updated', Callable (self, 'po_node_viewports_updated'))
 po_node
 connect_child_po_node_manager_signal (child_po_node_manager: PixelOverNodeManager):
 .connect_child_po_node_manager_signal (child_po_node_manager)
 child_po_node_manager.is_in_group ('pixel_over_shader_layer_manager'):
  .connect ('layer_viewports_updated', Callable (self, 'po_node_update_all_viewports'))

 deconnect_child_po_node_manager_signal (child_po_node_manager: PixelOverNodeManager):
 .deconnect_child_po_node_manager_signal (child_po_node_manager)
 child_po_node_manager.is_in_group ('pixel_over_shader_layer_manager'):
  .disconnect ('layer_viewports_updated', Callable (self, 'po_node_update_all_viewports'))
 ()

 po_node_update_all_viewports ():
 po_node:
  .update_all_viewports ()

 get_texture_before_effects () -> Texture2D:
 po_node.get_texture_before_effects ()

 _get_sub_layer_po_node ():
 po_node