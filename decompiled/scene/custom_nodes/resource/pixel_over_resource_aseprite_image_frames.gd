extends PixelOverResourceImageFrames

 PixelOverResourceAsepriteImageFrames

 input_from_aseprite: = InputResAsepriteData.new ('aseprite_from_aseprite', 'db_resource')
 input_aseprite_flatten: = InputBoolData.new ('aseprite_flatten', 'db_resource')
 input_aseprite_layer: = InputNumberData.new ('aseprite_layer', 'db_resource')

 need_regenerate: = False

 func get_type () -> String:
 'aseprite_image_frames'

 func get_external_ext () -> Array:
 []

 func get_internal_ext () -> Array:
 []

 is_editable () -> bool:
 True

 set_aseprite_from_aseprite (value):
 value is PixelOverResourceAseprite:
  ase_file = value.get_ase_file ()
  ase_file:
   .set_max_value (max (1, ase_file.layers.size ()))
  .set_value_no_signal (value.input_object_name.get_value ())
 ()

 set_aseprite_layer (_value):
 ()

 set_aseprite_flatten (value):
 .disabled = value
 ()

 get_source () -> PixelOverResourceAseprite:
 input_from_aseprite.value is PixelOverResourceAseprite:
  input_from_aseprite.value
 None

 regenerate ():
 source: = get_source ()
 new_image_frames: = ImageFrames.new ()
 source:
  images: Array = source.get_flat_images () if input_aseprite_flatten.get_value () else source.get_layer_images (int (input_aseprite_layer.get_value ()) - 1)
  durations: = source.get_frame_durations ()
  k in images.size ():
   delay: float = 0.1
   k < durations.size () and durations [k] > 0:
    = durations [k] / 1000.0
   .add_frame (images [k], delay)
 (new_image_frames)
 ()

 get_resource_for_export (from_project: Node = None) -> Dictionary:
 .set_value (SAVE.path_only)
 super.get_resource_for_export (from_project)



 synchronize_res (res: Resource = get_resource ()):
 OK

 _handle_set_resource_from_data_err (data: Dictionary, err: int):
 ()

 _request_regenerate ():
 = True
 .call_deferred ()

 _init ():
 ._init ()
 = False

 _process_deferred ():
 ()
 need_regenerate:
  = False






  ({})