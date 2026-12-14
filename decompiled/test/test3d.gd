@@tool
 Node


 var depth_map: Texture2D
 var update_depth: = False: set = _update_depth

 _update_depth (new_val):
 img = depth_map.get_image ()
 min_v = 1.0
 x in img.get_width ():
  y in img.get_height ():
   v = img.get_pixel (x, y).r
   v > 0 and v < min_v:
    = v
 (min_v)


 _ready ():
 (load ('user://planchier1.tres'))
 multi_mesh_instance2.multimesh.set_instance_transform (0, Transform3D.IDENTITY)
 multi_mesh_instance2.multimesh.custom_data_array

 var weight: = 8.0