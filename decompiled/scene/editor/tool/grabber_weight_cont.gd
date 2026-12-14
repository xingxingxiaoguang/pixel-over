class_name GrabberWeight extends Grabber

 request_auto_weight ()
 request_bones_weight_change (new_bones_weight)
 request_bones_weight_gui_change (offset)

 var bones_weight: = []: set = set_bones_weight
 var bone_objects: = []

 curr_scale: = 0.0: set = set_curr_scale
 max_weight: = 0.0

 selected_bone_idx: = -1
 point_idx: = -1

 one_bone: = True
 dialog

 tween_scale: Tween

 set_bones_weight (value):
 = value
 = 0.0
 = True
 k in bones_weight:
  k > 0 and max_weight > 0:
   = False
  += k
 max_weight > 0:
  k in bones_weight.size ():
   [k] /= max_weight

  = 1.0
 is_instance_valid (dialog):
  .init (bone_objects, bones_weight)
 ()

 set_curr_scale (value):
 = value
 ()

 _animate (target: float):
 target >= 1 and disabled:
  
 target == 0 and selected:
  
 ! grabber:
  

 tween_scale and tween_scale.is_running ():
  .kill ()
 = create_tween ()
 .tween_property (self, 'curr_scale', target, 0.1)

 _draw ():
 curr_weight: = 0.0
 radius = 8 + 8 * (curr_scale)
 selected_bone_idx != -1 and bones_weight.size () > selected_bone_idx and bones_weight [selected_bone_idx] != 1 and selected:
  .mouse_default_cursor_shape = Control.CURSOR_VSIZE
 bones_weight.is_empty ():
  .mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
 :
  .mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

 bones_weight.is_empty () or max_weight == 0:
  (Vector2.ZERO, radius, Color.BLACK)
  

 k in bones_weight.size ():
  bones_weight [k] <= 0:
   
  bone_objects.size () <= k:
   
  bone_objects [k].is_deleted ():
   
  ! bone_objects [k].transform_tooltip:
   
  r = radius
  selected_bone_idx != -1:
   *= (0.7 if k != selected_bone_idx else 1.3)
  r_bg = r + 2
  r_bg_accent = r + 2
  color: Color = bone_objects [k].transform_tooltip.get_bone_color ()
  ! selected:
   .a = 0.5
  ! one_bone:
   center: = Vector2.ZERO
   start_angle: float = curr_weight * 2 * PI - PI / 2
   end_angle: float = (curr_weight + bones_weight [k]) * 2 * PI - PI / 2
   point_count: = 50
   points: Array = []
   points_bg: Array = []
   points_bg_accent: Array = []
   colors: Array = []
   .resize (point_count + 1)
   .resize (point_count + 1)
   .resize (point_count + 1)
   .resize (point_count + 1)
   [0] = center
   [0] = center
   [0] = color
   delta_angle = end_angle - start_angle
   i in range (point_count):
    theta = (i / (point_count - 1.0)) * delta_angle + start_angle
    [i + 1] = center + Vector2 (cos (theta), sin (theta))
    [i + 1] = points [i + 1]
    [i + 1] = points [i + 1]
    [i + 1] *= r
    [i + 1] *= r_bg
    [i + 1] *= r_bg_accent
    [i + 1] = color
   selected:
    (points_bg, Settings.theme_color_primary.get_value ())

   (points, colors)

  :
   selected:
    (Vector2.ZERO, r_bg, Settings.theme_color_primary.get_value ())

   (Vector2.ZERO, r, color)
  += bones_weight [k]

 click_pos: = Vector2.ZERO
 moved: = False
 old_weights: = []
 was_selected: = False
 _grabber_gui_input (event):
 event is InputEventMouseButton and (event.button_index == MOUSE_BUTTON_LEFT):
  event.pressed:
   = event.position
   grabber in get_parent ().get_children ():
    grabber.selected:
     .old_weights = grabber.bones_weight.duplicate ()
   = False
   = selected
   ! selected:
    ! Input.is_key_pressed (KEY_SHIFT) and ! Input.is_key_pressed (KEY_CTRL) and event.button_index == MOUSE_BUTTON_LEFT:
     k in get_parent ().get_children ():
      .selected = False
    = True
  :
   (! moved or selected_bone_idx == -1) and was_selected:
    = preload ('res://scene/editor/dialog/mesh2d_point_weight_dialog.tscn').instantiate ()
    .add_dialog (dialog)
    .init (bone_objects, bones_weight)
    .bones_weight_changed.connect (_dialog_bones_weight_changed)
    .auto_bones_weight.connect (_dialog_auto_bones_weight)

   = False
 selected_bone_idx != -1 and event is InputEventMouseMotion and Input.is_mouse_button_pressed (MOUSE_BUTTON_LEFT):
  = True
  click_pos != event.position:
   .emit (click_pos.y - event.position.y)


 _dialog_bones_weight_changed (new_bones_weight):
 .emit (new_bones_weight)

 _dialog_auto_bones_weight ():
 .emit ()