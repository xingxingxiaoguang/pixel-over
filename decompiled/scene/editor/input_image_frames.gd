class_name EditorInputImageFrames extends EditorInputResource

 var input_orderer_container: = $v_cont / manage_cont / input_orderer_container

 _sync_input ():
 input_data:
  input_orderer_container:
   .visible = _get_value () is Array
   _get_value () is Array:
    .init (_get_value ())
   :
    .init ([])
   k in input_orderer_container.get_inputs ():
    .input_data.flags = input_data.flags
 ._sync_input ()




 _on_load_dialog_files_selected (paths: PackedStringArray):
 (paths)

 _on_save_dialog_file_selected (path: String):
 Global.is_aimage (path) and _get_value () is Array:
  tmp: ImageFrames = ImageFrames.new ()
  v in _get_value ():
   v is PixelOverResourceImage:
    .add_frame (v.get_image (), 0.1)
  .save_gif (path)
 :
  ._on_save_dialog_file_selected (path)



 _on_input_orderer_container_values_updated ():
 _get_value () is Array:
  .request_set_value (input_orderer_container.get_values ())