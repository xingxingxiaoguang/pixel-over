class_name PixelOverResourceSpriteSheetImageFrames extends PixelOverResourceImageFrames

 input_from_spritesheet: = InputResImgData.new ('spritesheet_from_spritesheet', 'db_resource')

 input_splitby = InputSelectData.new ('spritesheet_splitby', 'db_resource')
 input_columns = InputNumberData.new ('spritesheet_columns', 'db_resource')
 input_rows = InputNumberData.new ('spritesheet_rows', 'db_resource')
 input_size = InputVec2Data.new ('spritesheet_size', 'db_resource')
 input_margin = InputVec2Data.new ('spritesheet_margin', 'db_resource')
 input_padding = InputVec2Data.new ('spritesheet_padding', 'db_resource')


 input_all = InputBoolData.new ('spritesheet_all', 'db_resource')
 input_number = InputNumberData.new ('spritesheet_number', 'db_resource')

 no_generation: = False
 need_update_cells: = False

 get_column_and_row () -> Vector2:
 Vector2 (input_columns.value, input_rows.value)

 get_cells () -> Vector2:
 ! input_from_spritesheet.get_texture ():
  Vector2.ZERO
 img_size: Vector2 = input_from_spritesheet.get_texture ().get_size () - input_margin.get_value ()
 cells = img_size / (input_size.get_value () + input_padding.get_value ())
 cells.floor ()

 get_cell_rect (idx: int) -> Rect2:
 pos: Vector2 = input_margin.get_value ()
 cells: Vector2 = get_cells ()
 cells.x > 0:
  += Vector2 (idx % int (cells.x), floor (float (idx) / cells.x)) * (input_size.get_value () + input_padding.get_value ())
 Rect2 (pos, input_size.get_value ())

 set_spritesheet_from_spritesheet (value):
 ! input_from_spritesheet.get_texture ():
  .set_max_value (Vector2.ZERO)
  .set_default_value (0)
  .set_max_value (Vector2.ZERO)
  .set_max_value (Vector2.ZERO)
 :
  size = input_from_spritesheet.get_texture ().get_size ()
  .set_max_value (size)
  .set_default (size)
  .set_max_value (size)
 ()
 value:
  .set_value_no_signal (value.input_object_name.get_value ())

 set_spritesheet_splitby (value):
 .visible = value == 0
 .visible = value == 0
 .visible = value == 1
 ()

 set_spritesheet_all (value):
 .disabled = value
 (input_all)

 set_spritesheet_columns (_value):
 (input_columns)

 set_spritesheet_rows (_value):
 (input_rows)

 set_spritesheet_size (_value):
 (input_size)

 set_spritesheet_number (_value):
 (input_number)

 set_spritesheet_margin (_value):
 (input_margin)

 set_spritesheet_padding (_value):
 (input_padding)

 func get_type () -> String:
 'spritesheet_image_frames'

 func get_external_ext () -> Array:
 []

 func get_internal_ext () -> Array:
 []

 get_resource_for_export (from_project: Node = None) -> Dictionary:
 .set_value (SAVE.path_only)
 data: Dictionary = super.get_resource_for_export (from_project)
 data

 get_spritesheet_image () -> Image:
 ! input_from_spritesheet.get_texture ():
  None
 img: Image = input_from_spritesheet.get_texture ().get_image ()
 img is Image and ! img.is_empty ():
  .convert (Image.FORMAT_RGBA8)
  img
 None


 _request_update_cells (input: InputData = None):
 input and input.is_editing:
  
 = True
 .call_deferred ()

 _update_cells ():
 ! input_from_spritesheet.get_texture ():
  .set_max_value (0)
  .set_default_value (0)
  
 img_size: Vector2 = input_from_spritesheet.get_texture ().get_size () - input_margin.get_value ()
 input_splitby.value:
  :
   .set_max_value (input_columns.value * input_rows.value)
   .set_value_no_signal ((img_size / get_column_and_row ()).floor () - input_padding.get_value ())
   .set_max_value ((img_size / get_column_and_row ()).floor () - Vector2.ONE)
  :
   cells = get_cells ()
   .set_max_value (cells.x * cells.y)
   .set_value_no_signal (cells.x)
   .set_value_no_signal (cells.y)
   .set_max_value (img_size - Vector2.ONE)
 .set_default (input_number.get_max_value ())
 input_all.get_value ():
  .set_value_no_signal (input_number.get_max_value ())
 no_generation:
  ()
  

 ({})
 ()

 _handle_set_resource_from_data_err (data: Dictionary, err: int):

 new_image_frames: = ImageFrames.new ()
 sp_img: = get_spritesheet_image ()
 sp_img:
  k in input_number.get_value ():
   rect: Rect2 = get_cell_rect (k)
   rect.size == Vector2.ZERO:
    
   img: Image = Image.create_empty (rect.size.x, rect.size.y, False, Image.FORMAT_RGBA8)
   .blit_rect (sp_img, rect, Vector2.ZERO)
   .generate_mipmaps ()
   .add_frame (img, 0.1)
 (new_image_frames)
 ()

 is_editable () -> bool:
 True

 _init ():
 ._init ()
 = False

 _process_deferred ():
 ()
 need_update_cells:
  ()
  = False