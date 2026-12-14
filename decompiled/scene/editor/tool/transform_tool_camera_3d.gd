class_name TransformToolCamera3D extends TransformToolVisual3D




 FRUSTUM_DISTANCE_PX: = 64.0

 _ready ():
 ._ready ()
 ()

 _draw ():
 ._draw ()
 ()
 ! linked_po_node or ! linked_po_node.get_layer () or ! linked_po_node.get_layer ().po_node:
  
 camera: Camera3D = linked_po_node.get_camera_3d ()
 camera == None:
  
 color: Color = _get_camera_box_color (selected_color if selected else unselected_color)
 corners: PackedVector3Array = linked_po_node.get_frustum_corners_3d (FRUSTUM_DISTANCE_PX)
 corners.size () != 4:
  
 pts: PackedVector2Array = []
 c in corners:
  .push_back (get_tool_pos_from_po_pos (PixelOverGeometry3D.get_unprojected (camera, c)) - global_position)
 (Transform2D.IDENTITY)
 (pts + PackedVector2Array ([pts [0]]), color)
 linked_po_node.is_orthogonal ():

  back: Vector3 = linked_po_node.get_global_transform ().basis.z.normalized () * FRUSTUM_DISTANCE_PX * linked_po_node.get_layer ().po_node.pixel_size
  i in corners.size ():
   from: Vector2 = get_tool_pos_from_po_pos (PixelOverGeometry3D.get_unprojected (camera, corners [i] + back)) - global_position
   (from, pts [i], color)
 :
  p in pts:
   (origin, p, color)

 _hide_scale_grabbers ():
 linked_po_node:
  k in grabs_scale:
   .get_parent ().visible = False