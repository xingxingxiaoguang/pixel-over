class_name AdvancedSelection extends Panel

 selection_start_transform (grabber)
 selection_transform (grabber)
 selection_end_transform (grabber)
 right_clicked

 Mode {
 ,
 ,
 


 var selection_margin: = 1
 var external_control: = True
 var grabber_h: = False
 var grabber_v: = False
 var move_h: = False
 var move_v: = False

 var grabber_left: = $grabber_left
 var grabber_right: = $grabber_right
 var grabber_top: = $grabber_top
 var grabber_bottom: = $grabber_bottom
 var grabbers_h: = [grabber_left, grabber_right]
 var grabbers_v: = [grabber_top, grabber_bottom]
 var grabbers_pos: = [grabber_left, grabber_top]
 var grabbers_size: = [grabber_right, grabber_bottom]

 mode: Mode = Mode.HIDDEN: set = set_mode

 selection_start_pos: Vector2
 start_rect: Rect2
 current_rect: Rect2

 set_rect (new_rect: Rect2):
 = new_rect.position
 new_rect.size.x < 0:
  .x = - new_rect.size.x
  .x -= size.x

  .anchor_left = 0.0
  .anchor_right = 0.0
  .offset_left = 0
  .offset_right = grabber_right.size.x

  .anchor_left = 1.0
  .anchor_right = 1.0
  .offset_left = - grabber_right.size.x
  .offset_right = 0
 :
  .x = new_rect.size.x

  .anchor_left = 1.0
  .anchor_right = 1.0
  .offset_left = - grabber_right.size.x
  .offset_right = 0

  .anchor_left = 0.0
  .anchor_right = 0.0
  .offset_left = 0
  .offset_right = grabber_right.size.x

 new_rect.size.y < 0:
  .y = - new_rect.size.y
  .y -= size.y

  .anchor_top = 1.0
  .anchor_bottom = 1.0
  .offset_top = - grabber_right.size.y
  .offset_bottom = 0

  .anchor_top = 0.0
  .anchor_bottom = 0.0
  .offset_top = 0
  .offset_bottom = grabber_right.size.y
 :
  .y = new_rect.size.y

  .anchor_top = 0.0
  .anchor_bottom = 0.0
  .offset_top = 0
  .offset_bottom = grabber_right.size.y

  .anchor_top = 1.0
  .anchor_bottom = 1.0
  .offset_top = - grabber_right.size.y
  .offset_bottom = 0

 update_selection (new_pos: Vector2):
 mode != Mode.SELECTING:
  
 new_pos.x < selection_start_pos.x:
  .x = new_pos.x
  .x = selection_start_pos.x - position.x
 :
  .x = selection_start_pos.x
  .x = new_pos.x - selection_start_pos.x
 new_pos.y < selection_start_pos.y:
  .y = new_pos.y
  .y = selection_start_pos.y - position.y
 :
  .y = selection_start_pos.y
  .y = new_pos.y - selection_start_pos.y
 = get_rect ()
 (current_rect)

 get_selection_rect () -> Rect2:
 rect: = get_global_rect ()
 .position -= Vector2.ONE * selection_margin
 .size += Vector2.ONE * 2 * selection_margin
 rect

 set_mode (new_mode: Mode):
 = new_mode
 = mode != Mode.HIDDEN
 = MOUSE_FILTER_IGNORE if mode != Mode.SELECTED else MOUSE_FILTER_STOP
 grabber in grabbers_h:
  .visible = grabber_h and mode == Mode.SELECTED and size.x > 40
 grabber in grabbers_v:
  .visible = grabber_v and mode == Mode.SELECTED and size.y > 40
 = CURSOR_MOVE if move_h or move_v else CURSOR_ARROW

 _ready () -> void:
 (Mode.HIDDEN)
 grabber in [$grabber_right, $grabber_left, $grabber_top, $grabber_bottom]:
  .grabber.gui_input.connect (_on_resize_grabber_gui_input.bind (grabber))

 resizing: = False
 moving: = False

 _on_gui_input (event: InputEvent) -> void:
 mode != Mode.SELECTED:
  
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
  event.pressed:
   .emit ()
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = True
   = get_rect ()
   = get_rect ()
   .emit (None)
  moving:
   = False
   .emit (None)
 event is InputEventMouseMotion and moving and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  move_h:
   .position.x += event.relative.x
  move_v:
   .position.y += event.relative.y
  ! external_control:
   (current_rect)
  .emit (None)

 _on_resize_grabber_gui_input (event: InputEvent, grabber: Grabber):
 mode != Mode.SELECTED:
  
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
  event.pressed:
   .emit ()
 event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
  event.pressed:
   = True
   = get_rect ()
   = get_rect ()
   .emit (grabber)
  resizing:
   = False
   .emit (grabber)
 event is InputEventMouseMotion and resizing and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  grabber == grabber_left:
   .position.x += event.relative.x
   .end.x = start_rect.end.x
  grabber == grabber_right:
   .size.x += event.relative.x
  grabber == grabber_top:
   .position.y += event.relative.y
   .end.y = start_rect.end.y
  grabber == grabber_bottom:
   .size.y += event.relative.y
  ! external_control:
   (current_rect)
  .emit (grabber)


 _on_item_rect_changed () -> void:
 grabber in grabbers_h:
  .grabber.custom_minimum_size.y = size.y + 30
  ._on_grabber_minimum_size_changed ()
 grabber in grabbers_v:
  .grabber.custom_minimum_size.x = size.x + 30
  ._on_grabber_minimum_size_changed ()