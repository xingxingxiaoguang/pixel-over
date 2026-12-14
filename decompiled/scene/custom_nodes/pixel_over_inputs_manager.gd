extends Node

 PixelOverInputsManager

 start_loading ()
 finish_loading (err)
 request_add_key (po_manager, input, sub_idx, create_track)
 request_add_track (po_manager, input, sub_idx)
 name_changed (new_name)
 request_switch_tool (tool_id)
 version_changed ()
 resource_ready ()

 selection_updated ()

 var local_undo_redo: bool = False
 var animatable: = True

 input_object_name: InputTextData

 type: String

 inputs: Array
 collapses: Array

 icon: Texture2D = Global.pixelover_icon

 selected: bool = False

 multi_selected: bool = False

 loading: bool = True

 undo_redo: POUndoRedo
 last_undo_redo_ver: = 1

 project_node: SpritesheetEditor



 get_type () -> String:
 type

 get_project_node () -> SpritesheetEditor:
 project_node:
  project_node
 Global.get_active_project ()

 get_tooltip_texture () -> Texture2D:
 None

 init_resources (meta: Dictionary):
 k in inputs:
  k is InputResData:
   .set_value_from_imported (meta.get ('resource_data', None))
   

 get_resources_for_export () -> Array:
 res: = []
 k in inputs:
  = k.get_resources_for_export () + res
 res

 get_cont () -> Node:
 parent: Node = get_parent ()
 parent is PixelOverNodeManager:
  parent.get_cont ()
 parent is Node:
  parent
 None

 set_object_name (value: String):
 = generate_serial_name (value)
 input_object_name and name != value and ! input_object_name.is_editing:
  .set_value_no_signal (name)
 .emit (input_object_name.get_value ())

 generate_serial_name (name_string: String) -> String:
 = name_string.validate_node_name ()

 not _name_exists (name_string):
  name_string

 nums: = ''


 i in range (name_string.length () - 1, -1, -1):
  c: = name_string [i]
  c.is_valid_int ():
   = c + nums
  :
   

 nnsep: = ''
 name_last_index: = name_string.length () - nnsep.length () - nums.length ()


 nums.length () > 0 and name_last_index >= 0 and name_string.substr (name_last_index, nnsep.length ()) == nnsep:

  = name_string.substr (0, name_last_index + nnsep.length ())
 :
  = ''

 True:
  attempt: = String (name_string + nums)

  not _name_exists (attempt):
   attempt
  :
   nums.length () == 0:

    = '2'
    += nnsep
   :
    = increase_numeric_string (nums)
 name_string

 _name_exists (n: String) -> bool:
 child in get_parent ().get_children ():
  child != self and child.name == n:
   True
 False

 increase_numeric_string (s: String) -> String:
 res: = s
 carry: = res.length () > 0
 i in range (res.length () - 1, -1, -1):
  not carry:
   
  c: = s [i]
  c == '9':

   [i] = '0'
  :
   [i] = String.chr (c.unicode_at (0) + 1)
   = False
 carry:
  = '1' + res
 res


 get_object_name () -> String:
 name

 get_exported_tags (project: Node) -> Dictionary:
 data: = {}
 ['id'] = Global.get_manager_id (self, project)
 type != '':
  ['type'] = type
 data

 load_inputs_data (po_file: PixelOverFile, init_default = True, from_project = get_project_node ()):
 err: = po_file.parse_next ()
 inputs_values: = {}
 err != ERR_FILE_EOF and po_file.get_current_var_name () != '':
  [po_file.get_current_var_name ()] = po_file.get_current_var_value ()
  = po_file.parse_next ()
 input in inputs:
  ! input.prevent_save:
   .set_value_from_imported (inputs_values.get (input.id, input.base_default_value), init_default, from_project)
   .lock = inputs_values.get (input.id + ':lock', input.lock)
 from_project and ! from_project.is_connected ('project_loaded', Callable (self, '_awaiting_project_loaded')):
  .connect ('project_loaded', Callable (self, '_awaiting_project_loaded').bind (), CONNECT_ONE_SHOT)

 _awaiting_project_loaded (from_project):
 

 undo () -> String:
 ! selected:
  ''
 ()
 ('undo')
 msg: = 'Nothing to undo'
 ! loading and undo_redo and undo_redo.has_undo ():
  .undo ()
 msg

 redo () -> String:
 ! selected:
  ''
 msg: = 'Nothing to redo'
 ! loading and undo_redo and undo_redo.has_redo ():
  .redo ()
 msg







 _init ():
 ()

 _before_ready ():
 

 _ready ():
 ()
 ('pixel_over_inputs_manager')
 local_undo_redo:
  = POUndoRedo.new ()
  .connect ('version_changed', Callable (self, '_undo_redo_version_changed'))

 _notification (what):

 what == NOTIFICATION_PREDELETE and local_undo_redo and is_instance_valid (undo_redo):
  .free ()

 init ():
 

 init_inputs ():
 tmp = PixelOverInputGenerator.new ()
 .fill_inputs (self)

 _undo_redo_version_changed ():
 undo_redo and undo_redo.get_version () != last_undo_redo_ver:
  = undo_redo.get_version ()
  .emit ()

 _input_request_set_value (input: InputData, new_value):
 local_undo_redo:
  undo_redo:
   .create_action (tr ('Set') + ' ' + input.get_pretty_name (), POUndoRedo.MERGE_ENDS)
   .add_do_method (input.set_value.bind (new_value))
   .add_undo_method (input.set_value.bind (input.value))
   .commit_action ()

 _input_request_set_default (input: InputData, new_value):
 local_undo_redo:
  undo_redo:
   .create_action (tr ('Set') + ' ' + input.get_pretty_name () + ' ' + tr ('default'), POUndoRedo.MERGE_ENDS)
   .add_do_method (input.set_default.bind (new_value))
   .add_undo_method (input.set_default.bind (input.default_value))
   .commit_action ()

 _get_valid_inputs_basis (input) -> Array:
 [input]

 _get_valid_input_for_animation (input: InputData) -> InputData:
 input

 _add_key (input, sub_idx: = -1, create_track = True):
 .emit (self, _get_valid_input_for_animation (input), sub_idx, create_track)

 _add_track (input, sub_idx: = -1):
 .emit (self, _get_valid_input_for_animation (input), sub_idx)

 copy_inputs_value (copied_node: PixelOverInputsManager, exclude: = []):
 input in inputs:
  ! input.id in exclude:
   (copied_node, input.id)

 copy_input_value (copied_node: PixelOverInputsManager, input_id: String):
 input = get_input (input_id)
 input == None:
  
 copied_input = copied_node.get_input (input.id)
 id in input.can_copy_from:
  copied_input != None:
   
  = copied_node.get_input (id)
 copied_input == None:
  
 ! input.prevent_copy and ! input.prevent_save:
  .copy_from (copied_input)

 resync_to_inputs ():
 input in inputs:
  ! input.prevent_save:
   .resync ()

 resync_from_node (model: PixelOverInputsManager, exclude: = []):
 ! model.loading:
  (model, exclude)


 get_hud_inputs (tab: = '', any_tab: = False, uncollapse_all: = False) -> VBoxContainer:
 PixelOverInputGenerator.create_hud_inputs (self, tab, any_tab, uncollapse_all)

 select (new_multi_selected = False):
 = new_multi_selected
 = True
 .emit ()

 deselect ():
 = False
 = False
 .emit ()

 is_selected () -> bool:
 selected

 is_multi_selected () -> bool:
 is_selected () and multi_selected

 get_inputs_dictionary_data () -> Dictionary:
 res: = {}
 input in inputs:
  [input.id] = input.get_dictionary_data ()
 res

 is_inputs_default_value ():
 input in inputs:
  ! input.is_value_default ():
   False
 True

 get_input (input_id: String, from_path: = False):
 from_path:
  ':' in input_id:
   = input_id.split (':') [0]
 input in inputs:
  input.id == input_id:
   input
 None

 resync_from_dictionary (values: Dictionary, exclude: = []):
 input in inputs:
  input.id in exclude:
   
  from_id = input.id
  ! values.has (from_id):
   id in input.can_copy_from:
    values.has (id):
     = id
     
  ! input.prevent_copy and ! input.prevent_save:
   values.has (from_id):
    .set_data_from_dictionary (values [from_id])

 handle_event (event: InputEvent):
 k in inputs:
  k.has_signal ('handle_event'):
   .handle_event.emit (event)
  k is InputResData:
   res: = []
   k.get_value () is PixelOverResource:
    = [k.get_value ()]
   k.get_value () is Array:
    i in k.get_value ():
     i is PixelOverResource and ! res.has (i):
      .push_back (i)
   r in res:
    i in r.inputs:
     i.has_signal ('handle_event'):
      .handle_event.emit (event)

 _updated_animation (animation):
 

 _start_loading ():
 = True
 .emit ()

 _finish_loading (err):
 = False
 .emit (err)

 _process_deferred ():
 