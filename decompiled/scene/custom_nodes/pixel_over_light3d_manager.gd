class_name PixelOverLight3DManager extends PixelOverNode3DManager

 light_3d_type: = InputSelectData.new ('light_3d_type', 'db_light')

 light_3d_color: = InputColorData.new ('light_3d_color', 'db_light')
 light_3d_intensity: = InputNumberData.new ('light_3d_intensity', 'db_light')
 light_3d_range: = InputNumberData.new ('light_3d_range', 'db_light')
 light_3d_attenuation: = InputNumberData.new ('light_3d_attenuation', 'db_light')
 light_3d_angle: = InputNumberData.new ('light_3d_angle', 'db_light')
 light_3d_angle_attenuation: = InputNumberData.new ('light_3d_angle_attenuation', 'db_light')
 light_3d_shadow: = InputBoolData.new ('light_3d_shadow', 'db_light')
 light_3d_shadow_opacity: = InputNumberData.new ('light_3d_shadow_opacity', 'db_light')
 light_node: Light3D



 set_light_3d_angle (value):
 ! light_node is SpotLight3D:
  
 .spot_angle = value
 ()

 set_light_3d_angle_attenuation (value):
 ! light_node is SpotLight3D:
  
 .spot_angle_attenuation = value
 ()

 set_light_3d_attenuation (value):
 light_node is OmniLight3D:
  .omni_attenuation = value
 light_node is SpotLight3D:
  .spot_attenuation = value
 :
  
 ()

 set_light_3d_range (value):
 light_node is OmniLight3D:
  .omni_range = value
 light_node is SpotLight3D:
  .spot_range = value
 :
  
 ()

 set_light_3d_color (value):
 ! light_node:
  
 .light_color = value
 ()

 set_light_3d_intensity (value):
 ! light_node:
  
 .light_energy = value
 ()

 set_light_3d_shadow (value):
 .visible = value
 ! light_node:
  
 .shadow_enabled = value
 ()

 set_light_3d_shadow_opacity (value):
 ! light_node:
  
 .shadow_opacity = value / 100.0
 ()


 set_light_3d_type (value):
 ! po_node:
  
 light_node is Light3D:
  .remove_child (light_node)
  .queue_free ()
  = None
 value:
  :
   = OmniLight3D.new ()
  :
   = SpotLight3D.new ()
  :
   = DirectionalLight3D.new ()
 i in 20:
  .set_layer_mask_value (i + 1, True)
 .add_child (light_node)
 .owner = po_node
 (value)
 ()

 _update_light_inputs (value):
 input in inputs:
  input.has_meta ('light'):
   valid = input.get_meta ('light', -1) == -1 or value == input.get_meta ('light', -1)
   .visible = valid
   valid:
    .resync ()
 .visible = value != 2
 .visible = value != 2

 _init ():
 ()
 

 _before_ready ():
 = tr ('Light')
 = 'light3d'
 = Global.light_icon

 _ready ():
 ._ready ()
 ('pixel_over_light3d_manager')

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_light3d.tscn').instantiate ()
 .call_deferred ('resync')
 po_node

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 selected:
  None
 = preload ('res://scene/editor/tool/transform_tool_light_3d.tscn').instantiate ()
 .main_node = main_node
 .linked_po_node = self
 .linked_position_input = input_object_position_3d
 .linked_rotation_input = input_object_rotation_3d
 .linked_scale_input = input_object_scale_3d
 transform_tooltip

 _update_aabb ():
 ! po_node:
  
 aabb = AABB (Vector3.ZERO, Vector3.ZERO)
 k in po_node.get_children ():
  k is Light3D:
   = k.get_aabb ()
   .size /= po_node.global_transform.basis.get_scale ()
   .position /= po_node.global_transform.basis.get_scale ()
 .aabb == aabb

 _delete_rec ():
 ()
 = None