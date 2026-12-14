extends EditorInputResource

 EditorInputMtl

 var input_orderer_container: = $v_cont / manage_cont / input_orderer_container

 update_icon (new_icon = None):
 input_data.value is PixelOverResource:
  mats: Array = input_data.value.get_arr_materials ()
  mats.is_empty ():
   '%button_import'.icon = None
   .update_icon (None)
   
  cont: = $viewport / mesh_cont
  k in cont.get_children ():
   .queue_free ()
  k in mats.size ():
   mesh_instance = MeshInstance3D.new ()
   .mesh = SphereMesh.new ()
   .mesh.material = mats [k]
   .add_child (mesh_instance)
   mats.size () > 1:
    .position.x = 1.5 * (float (k) - float (mats.size ()) / 2.0)
    .position.y = 1 if k % 2 == 0 else -1
  viewport / camera_cont / camera.size = 2 * mats.size ()
  '%button_import'.icon = $viewport.get_texture ()
  .update_icon (None)
 :
  '%button_import'.icon = None
  .update_icon (None)


 _set_dropdown_items (clear: = True):
 ! button_dropdown:
  
 popup: PopupMenu = button_dropdown.get_popup ()
 clear:
  ()
 .add_icon_item (Global.add_icon, 'Create', Items.CREATE)
 .add_separator ()
 ._set_dropdown_items (False)

 _on_dropdown_item_pressed (id: int):
 ._on_dropdown_item_pressed (id)
 ! input_data:
  
 id:
  .CREATE:
   tmp = PixelOverResources.add_and_get_resource (PixelOverResourceMaterial.new (), {}, input_data.get_project_node ())
   .request_set_value ([tmp])

 _sync_input ():
 ._sync_input ()
 input_orderer_container:
  .visible = _get_value () is Array
  _get_value () is Array:
   .init (_get_value ())
  :
   .init ([])
  has_input_selected = False
  inputs = input_orderer_container.get_inputs ()
  k in inputs:
   k is EditorInputDropDownButton:
    k.input.button_pressed:
     = True
     (True, k)
    k._get_value ():
     ._get_value ().palette_set_layer_vp ($viewport)
    ! k.is_connected ('selected', Callable (self, '_input_selected')):
     .connect ('selected', Callable (self, '_input_selected').bind (k))
  ! has_input_selected and _is_parent_valid ():
   ! inputs.is_empty ():
    [0].input.button_pressed = True
    (True, inputs [0])
 is_res = input_data.value is PixelOverResource
 is_res or input_data.value == None:
  _is_parent_valid ():
   k in get_parent ().get_children ():
    k != self:
     .queue_free ()
 '%button_import'.visible = is_res
 '%button_import'.tooltip_text = input_data.value.get_path () if is_res else ''
 ()

 _input_selected (value, input):
 ! _is_parent_valid ():
  .input.set_pressed_no_signal (False)
  
 ! value and input:
  .input.set_pressed_no_signal (True)
  
 focus_id: = ''
 get_viewport ().gui_get_focus_owner () and get_viewport ().gui_get_focus_owner ().has_meta ('input'):
  tmp = get_viewport ().gui_get_focus_owner ().get_meta ('input', None)
  tmp is EditorInput:
   = tmp.get_id ()
 k in get_parent ().get_children ():
  k != self:
   ().remove_child (k)
   .queue_free ()
 ! input:
  
 input.input_data and input.input_data.get_value () is PixelOverResource:
  ().add_child (input.input_data.get_value ().get_hud_inputs ())
  focus_id != '':
   k in Global.get_children_rec (get_parent ()):
    k is EditorInput:
     k.get_id () == focus_id:
      .call_deferred ('take_focus')
 k in input_orderer_container.get_inputs ():
  k is EditorInputDropDownButton and k != input:
   .input.set_pressed_no_signal (False)

 _on_button_import_pressed ():
 dialog = Global.create_confirmation_dialog ('confirm_import')
 dialog:
  .connect ('confirmed', Callable (self, '_confirm_import'))

 _confirm_import ():
 ! input_data:
  
 ! input_data.value is PixelOverResource:
  
 get_project_node ():
  ().input_rest_pose_mode_data.request_set_value (0)
 mats_res: Array = []
 map = {}
 k in input_data.get_materials ():
  tmp = map.get (k, None)
  ! tmp:
   res_name: = ''
   k is Resource:
    = k.resource_name
   = PixelOverResources.add_and_get_resource (PixelOverResourceMaterial.new (), {'path': '', 'data': k, 'object_name': res_name}, input_data.get_project_node ())
   [k] = tmp
  .push_back (tmp)
 .request_set_value (mats_res)


 _on_input_orderer_container_values_updated ():
 _get_value () is Array:
  .request_set_value (input_orderer_container.get_values ())






 _is_parent_valid () -> bool:
 ! get_parent () is VBoxContainer:
  False
 get_parent ().has_meta ('hud_inputs_cont')


 _on_button_toggled (button_pressed):
 button_pressed:
  input:
   .button_pressed = False
  .show_popup ()
  