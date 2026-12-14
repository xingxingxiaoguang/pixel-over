@@tool
 MeshInstance3D

 var frames: MeshLibrary = None: set = set_frames

 var current_frame: int = 0: set = set_current_frame

 mesh_count = 0;

 set_frames (v):
 = v;
 = 0
 v == None:
  = 0;
  .mesh = None;
 :
  = v.get_item_list ().size ()
  .mesh = v.get_item_mesh (0)

 set_current_frame (v):
 v >= 0 and v < mesh_count:
  = v
  .mesh = frames.get_item_mesh (v)