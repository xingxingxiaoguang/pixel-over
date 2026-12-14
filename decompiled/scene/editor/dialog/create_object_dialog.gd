extends POWindowDialog

 CreateObjectDialog

 create_object (object_type, parent, metadata)
 convert_object (object_type)

 parent
 convert_mode: = False: set = set_convert_mode
 selected_po_node_managers: = []
 buttons: = []
 is_rest_mode: bool = True

 min_width: = 128

 object_buttons: = [
 
  : 'layer',
  : 'Layer',
  : Global.pixelover_icon,
  : 'shader2dlayer'
 ,
 
  : 'layer',
  : '3D Layer',
  : Global.pixelover_3d_icon,
  : 'shader3dlayer'
 ,
 
  : '2d',
  : 'Image',
  : Global.img_icon,
  : 'sprite',
  : [{'text': 'Empty'}, {'text': 'From File', 'meta': {'file': True}}, {'text': 'From Sprite sheet', 'meta': {'file': True, 'spritesheet': True}}]
 ,
 
  : '2d',
  : 'Animated Image',
  : Global.aimg_icon,
  : 'animatedsprite',
  : [{'text': 'Empty'}, {'text': 'From File', 'meta': {'file': True}}, {'text': 'From Sprite sheet', 'meta': {'file': True, 'spritesheet': True}}]
 ,
 
  : '2d',
  : 'Container',
  : Global.cont_2d_icon,
  : 'node2d'
 ,
 
  : '2d',
  : 'Shape',
  : Global.shape_icon,
  : 'shape'
 ,
 
  : '2d',
  : 'Bezier Shape',
  : Global.bezier_shape_icon,
  : 'beziershape'
 ,
 
  : '2d',
  : 'Line',
  : Global.line_icon,
  : 'line'
 ,
 
  : '2d',
  : 'Bone',
  : Global.bone_icon,
  : 'bone2d'
 ,
 
  : '2d',
  : 'Light',
  : Global.light_icon,
  : 'light2d'
 ,
 
  : '2d',
  : 'Camera 2D',
  : Global.camera_icon,
  : 'camera2d'
 ,
 
  : '2d',
  : 'Text',
  : Global.text_icon,
  : 'text2d'
 ,
 
  : '2d',
  : 'Gradient',
  : Global.gradient_icon,
  : 'gradient2d'
 ,
 
  : '3d',
  : 'Image',
  : Global.img_icon,
  : 'image3d',
  : [{'text': 'Empty'}, {'text': 'From File', 'meta': {'file': True}}, {'text': 'From Sprite sheet', 'meta': {'file': True, 'spritesheet': True}}]
 ,
 
  : '3d',
  : 'Animated Image',
  : Global.aimg_icon,
  : 'animatedimage3d',
  : [{'text': 'Empty'}, {'text': 'From File', 'meta': {'file': True}}, {'text': 'From Sprite sheet', 'meta': {'file': True, 'spritesheet': True}}]
 ,
 
  : '3d',
  : 'Container',
  : Global.cont_3d_icon,
  : 'node3d'
 ,
 
  : '3d',
  : 'Shape',
  : Global.shape_3d_icon,
  : 'shape3d'
 ,
 
  : '3d',
  : 'Scene',
  : Global.scene_3d_icon,
  : 'scene3d',
  : [{'text': 'Empty'}, {'text': 'From File', 'meta': {'file': True}}]
 ,
 
  : '3d',
  : 'Model',
  : Global.mesh_icon,
  : 'mesh',
  : [{'text': 'Empty'}, {'text': 'From File', 'meta': {'file': True}}]
 ,
 
  : '3d',
  : 'Bone',
  : Global.bone_icon,
  : 'bone3d'
 ,
 
  : '3d',
  : 'Light',
  : Global.light_icon,
  : 'light3d'
 ,
 
  : '3d',
  : 'Camera 3D',
  : Global.camera_icon,
  : 'camera3d'
 ,
 
  : '3d',
  : 'Text',
  : Global.text_icon,
  : 'text3d'
 ,
 
  : 'animation',
  : 'Animation',
  : Global.animation_icon,
  : 'animation'
 ,
 
  : 'animation',
  : 'Folder',
  : Global.animation_folder_icon,
  : 'animationfolder'
 ,
 
  : 'animation',
  : 'From File',
  : Global.import_icon,
  : 'animation',
  : {'file': True}
 ,


 set_convert_mode (value):
 get_node_or_null ('%info_message') == None:
  
 = value
 = 'Create' if ! value else 'Convert'
 '%info_message'.visible = ! value
 parent:
  '%collapse_layer'.visible = parent is PixelOverShaderLayerManager or parent is PixelOverCanvasManager
  '%collapse_2d'.visible = parent is PixelOverShader2DLayerManager or parent is PixelOverNode2DManager
  '%collapse_3d'.visible = parent is PixelOverShader3DLayerManager or parent is PixelOverNode3DManager
  collapse_animation.visible = parent is PixelOverAnimation or parent is PixelOverAnimationFolder
 ! is_rest_mode:
  collapse_layer.visible = False
  collapse_2d.visible = False
  collapse_3d.visible = False
 convert_mode:
  tmp: = False
  tmp2: = False
  types: = []
  i in selected_po_node_managers:
   i is PixelOverShaderLayerManager:
    = True
   i is PixelOverNode2DManager:
    = True
   i is PixelOverNode3DManager:
    = True
   i and ! i.type in types:
    .push_back (i.type)
  types.size () == 1:
   k in buttons:
    co = k.get_signal_connection_list ('pressed')
    co.is_empty ():
     
    callable = co.front ().get ('callable', None)
    ! callable is Callable:
     
    binds = callable.get_bound_arguments ()
    binds.is_empty ():
     
    .disabled = binds.front () in types
    .focus_mode = Control.FOCUS_NONE if k.disabled else Control.FOCUS_ALL
  '%collapse_layer'.visible = tmp
  '%collapse_2d'.visible = tmp2
  '%collapse_3d'.visible = tmp2
 k in buttons:
  ! k.disabled and k.is_visible_in_tree ():
   .grab_focus.call_deferred ()
   

 _ready ():
 ._ready ()
 button_data in object_buttons:
  convert_mode and button_data.type in ['camera2d', 'camera3d']:
   
  button: Button
  button_data.get ('items', []).is_empty () or convert_mode:
   = Button.new ()
   .pressed.connect (_create_object.bind (button_data.type, button_data.get ('metadata', {})))
  :
   = MenuButton.new ()
   b_popup: PopupMenu = button.get_popup ()
   item in button_data.get ('items', []):
    .add_item (item.get ('text'))
    .set_item_metadata (b_popup.item_count - 1, item.get ('meta'))
   .index_pressed.connect (_button_popup_index_pressed.bind (b_popup, button_data.type))
  .text = button_data.text
  .icon = button_data.icon
  .flat = False
  .custom_minimum_size = Vector2 (128, 48)
  button_data.cont:
   :
    layers_cont.add_child (button)
   :
    '2d_cont'.add_child (button)
   :
    '3d_cont'.add_child (button)
   :
    animation_cont.add_child (button)
  .push_back (button)
  button.size.x > min_width:
   = button.size.x
 k in buttons:
  .custom_minimum_size.x = min_width
 .x = min_width * 5 + 52
 (convert_mode)

 _button_popup_index_pressed (idx: int, b_popup: PopupMenu, type: String):
 metadata: = b_popup.get_item_metadata (idx)
 (type, metadata if metadata else {})

 _create_object (object_type: String, metadata: = {}):
 convert_mode:
  .emit (object_type)
 :
  .emit (object_type, parent, metadata)