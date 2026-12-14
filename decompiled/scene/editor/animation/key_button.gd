extends Control

 KeyHud

 var texture_button: = $texture_button

 Handle {
 ,
 ,
 ,
 


 po_m
 input: InputData
 sub_track_idx: = -1
 key_time: float
 key_value: Variant
 old_pos: Vector2
 tree_item: TreeItem

 id: int = -1

 multi_key: = []

 selected: = False

 to_be_selected: = False

 color_normal: = Color.WHITE
 color_pressed: = Color.WHITE

 BezierHandle:
 enabled: = False
 selected: = False
 to_be_selected: = False
 position: = Vector2.ZERO

 bezier_handles: = [BezierHandle.new (), BezierHandle.new ()]

 _draw () -> void:
 color: = Settings.theme_color_lighter.get_value ()
 handle in bezier_handles:
  ! handle.enabled:
   
  col: = color
  handle.selected:
   = Settings.theme_color_primary.get_value ()
  handle.to_be_selected:
   = Settings.theme_color_primary.get_value ()
  (handle.position, 3, col)
  (Vector2.ZERO, handle.position, col, 1, 4)

 _ready ():
 = position
 ()
 ()

 .connect ('po_theme_changed', Callable (self, '_po_theme_changed'))

 is_to_be_selected (handle: Handle = Handle.ANY) -> bool:
 bezier_handles.size () > handle:
  bezier_handles [handle].to_be_selected
 handle == Handle.ANY:
  to_be_selected:
   True
  h in bezier_handles:
   h.to_be_selected:
    True
  False
 :
  to_be_selected

 is_selected (handle: Handle = Handle.ANY) -> bool:
 bezier_handles.size () > handle:
  bezier_handles [handle].selected
 handle == Handle.ANY:
  selected:
   True
  h in bezier_handles:
   h.selected:
    True
  False
 :
  selected

 get_pos (handle: Handle = Handle.NONE):
 bezier_handles.size () > handle:
  position + bezier_handles [handle].position
 position + Vector2 (0, size.y / 2)

 get_global_pos (handle: Handle = Handle.NONE):
 bezier_handles.size () > handle:
  global_position + bezier_handles [handle].position
 global_position + Vector2 (0, size.y / 2)

 set_selected (value: bool, handle: Handle):

 ! value:
  = False
  h in bezier_handles:
   .selected = False
   .to_be_selected = False
  = False
 :
  bezier_handles.size () > handle:
   [handle].selected = True
   [handle].to_be_selected = False
  :
   = True
   = False
 = position
 ()

 set_to_be_selected (value: bool, handle: Handle = Handle.NONE):
 ! is_selected (handle):
  handle == Handle.NONE:
   = value
   ()
  bezier_handles.size () > handle:
   [handle].to_be_selected = value


 _update_button ():
 texture_button:
  .modulate = color_pressed if selected else color_normal
  to_be_selected:
   .modulate = color_pressed

 _po_theme_changed ():
 = Settings.theme_color_text.get_value ()
 = Settings.theme_color_primary.get_value ()
 ()

 get_dictionary (use_id: = True) -> Dictionary:
 data: = {'po_m': po_m, 'input': input, 'sub_track_idx': sub_track_idx}
 use_id:
  ['id'] = id
 :
  ['time'] = key_time
 data

 _to_string () -> String:
 str (get_dictionary ())