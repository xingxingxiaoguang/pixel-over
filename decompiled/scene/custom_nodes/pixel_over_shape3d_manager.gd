extends PixelOverVisual3DManager


 PixelOverShape3DManager


 input_fill_color: = InputColorData.new ('fill_color')
 input_shape_3d_type: = InputSelectData.new ('shape_3d_type')


 input_cylinder_top_radius: = InputNumberData.new ('cylinder_top_radius')
 input_cylinder_bottom_radius: = InputNumberData.new ('cylinder_bottom_radius')
 input_cylinder_height: = InputNumberData.new ('cylinder_height')
 input_cylinder_circle_segments: = InputNumberData.new ('cylinder_circle_segments')

 input_sphere_radius: = InputNumberData.new ('sphere_radius')
 input_sphere_height: = InputNumberData.new ('sphere_height')
 input_sphere_circle_segments: = InputNumberData.new ('sphere_circle_segments')
 input_sphere_subcircle_segments: = InputNumberData.new ('sphere_subcircle_segments')

 input_cube_size: = InputVec3Data.new ('cube_size')

 input_prism_size: = InputVec3Data.new ('prism_size')
 input_prism_slope: = InputNumberData.new ('prism_slope')

 input_mtls: = InputResMaterialsData.new ('mtls')



 get_related_dimension_type (po_node_manager):
 is_same_dimension (po_node_manager):
  type
 'shape'

 set_prism_slope (value):
 k in get_meshes ():
  ! k is PrismMesh:
   
  .left_to_right = value / 100
 ()

 set_prism_size (value):
 k in get_meshes ():
  ! k is PrismMesh:
   
  .size = value
 ()

 set_cube_size (value):
 k in get_meshes ():
  ! k is BoxMesh:
   
  .size = value
 ()

 set_sphere_subcircle_segments (value):
 k in get_meshes ():
  ! k is SphereMesh:
   
  .rings = value
 ()

 set_sphere_circle_segments (value):
 k in get_meshes ():
  ! k is SphereMesh:
   
  .radial_segments = value
 ()

 set_sphere_height (value):
 k in get_meshes ():
  ! k is SphereMesh:
   
  .height = value
 ()

 set_sphere_radius (value):
 k in get_meshes ():
  ! k is SphereMesh:
   
  .radius = value
 ()

 set_cylinder_height (value):
 k in get_meshes ():
  ! k is CylinderMesh:
   
  .height = value
 ()

 set_cylinder_circle_segments (value):
 k in get_meshes ():
  ! k is CylinderMesh:
   
  .radial_segments = value
 ()

 set_cylinder_top_radius (value):
 k in get_meshes ():
  ! k is CylinderMesh:
   
  .top_radius = value
 ()

 set_cylinder_bottom_radius (value):
 k in get_meshes ():
  ! k is CylinderMesh:
   
  .bottom_radius = value
 ()


 set_fill_color (new_value: Color):
 input_mtls.get_value ():
  
 get_mesh () and get_mesh ().material is StandardMaterial3D:
  ().material.albedo_color = new_value
  ()

 set_mtls (v):
 .visible = v == None
 v != None:
  .set_materials (input_mtls.get_materials ())
 :
  new_mat = StandardMaterial3D.new ()
  .transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_DEPTH_PRE_PASS
  .depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_ALWAYS
  .set_materials ([new_mat])
  .resync ()
 ()

 set_shape_3d_type (value: int):
 mesh: Mesh
 ('_update_mesh_inputs', value)
 value:
  :
   = BoxMesh.new ()
  :
   = SphereMesh.new ()
  :
   = CylinderMesh.new ()
  :
   = PrismMesh.new ()
 ! is_instance_valid (po_node):
  
 mesh:
  .set_mesh (mesh)
  .resync ()
  ()

 _update_mesh_inputs (value):
 input in inputs:
  input.has_meta ('shape'):
   .visible = value == input.get_meta ('shape')
   .resync ()
 .resync ()



 _init ():
 ()
 

 _before_ready ():
 = tr ('Shape')
 = 'shape3d'
 = Global.shape_3d_icon

 _ready ():
 ._ready ()
 ('pixel_over_shape3d_manager')

 _create_po_node () -> Node:
 = preload ('res://scene/custom_nodes/pixel_over_shape3d.tscn').instantiate ()
 .visible = True
 .call_deferred ('resync')
 po_node