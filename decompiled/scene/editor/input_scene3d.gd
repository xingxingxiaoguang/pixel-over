extends EditorInputResource

 EditorInputScene3d



 update_icon (new_icon = None):
 input:
  _get_value () is PixelOverResourceScene3d and input_data.icon_aabb is AABB and _get_value ().get_scene ():
   scene = _get_value ().get_duplicated_scene ()
   parent_scene: = $viewport / scene
   k in parent_scene.get_children ():
    .queue_free ()
   .add_child (scene)
   .adjust_camera_from_aabb (parent_scene, $viewport / camera_cont / camera, input_data.icon_aabb)
   .update_icon ($viewport.get_texture ())
  :
   .update_icon (None)