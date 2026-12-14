extends Object

 PixelOverInputGenerator

 fill_inputs (object: Object):
 .inputs = []
 i: = 0
 k in object.get_script ().get_script_property_list ():
  new_input = object.get (k.name)
  new_input is InputData:
   method: String = 'set_' + new_input.id
   .inputs_manager = object
   object.has_method (method):
    .connect ('value_changed', Callable (object, method))
   new_input.is_animatable () and object.has_method ('_add_key'):
    .request_add_key.connect (object._add_key)
   new_input.is_animatable () and object.has_method ('_add_track'):
    .request_add_track.connect (object._add_track)
   new_input.has_signal ('render_changed') and object.has_method ('_res_render_changed'):
    .connect ('render_changed', Callable (object, '_res_render_changed'))
   new_input.has_signal ('start_loading') and object.has_method ('_start_loading'):
    .connect ('start_loading', Callable (object, '_start_loading'))
    .connect ('finish_loading', Callable (object, '_finish_loading'))
   object.has_method ('_input_custom_signal'):
    .custom_signal.connect (_forward_custom_signal.bind (weakref (object), weakref (new_input)))
   object.local_undo_redo:
    new_input.can_undo_redo:
     ! new_input.is_connected ('request_to_set_value', Callable (object, '_input_request_set_value')):
      .connect ('request_to_set_value', Callable (object, '_input_request_set_value'))
   .inputs.push_back (new_input)
   .sub_order = i
   += 1
 .inputs.sort_custom (Callable (self, 'sort_input'))
 .collapses = generate_collapses_from_inputs (object.inputs)


 func _forward_custom_signal (key, data, weak_object: WeakRef, weak_input: WeakRef):
 object = weak_object.get_ref ()
 input = weak_input.get_ref ()
 object and input:
  ._input_custom_signal (key, data, input)

 func generate_collapses_from_inputs (inputs: Array):
 collapses: Array = []
 new_input in inputs:
  new_input and new_input.collapse != '':
   tmp = True
   c in collapses:
    c.display_name == new_input.collapse and c.title == new_input.title and c.tab == new_input.tab:
     = False
     .inputs.push_back (new_input)
     
   tmp:
    new_collapse = CollapseData.new (new_input.collapse, [new_input])
    .tab = new_input.tab
    .title = new_input.title
    .collapsed = False
    k in collapses:
     k.tab == new_collapse.tab:
      .collapsed = True
    .push_back (new_collapse)
 collapses


 func create_hud_inputs (po_m, tab = '', any_tab: = False, uncollapse_all: = False) -> VBoxContainer:
 cont: = VBoxContainer.new ()
 .set_meta ('hud_inputs_cont', True)
 .size_flags_horizontal = Control.SIZE_EXPAND_FILL
 .size_flags_vertical = Control.SIZE_EXPAND_FILL
 bdd: Bdd = Bdd.new ()
 collapses: Dictionary = {}
 titles: Dictionary = {}
 titles_last_collapse: Dictionary = {}
 input in po_m.inputs:
  input.tab == tab or any_tab:

   input.title != '' and ! titles.has (input.title):
    title: = Label.new ()
    .mouse_filter = Control.MOUSE_FILTER_IGNORE
    .align = HORIZONTAL_ALIGNMENT_CENTER
    .size_flags_horizontal = Control.SIZE_EXPAND_FILL
    .text = input.title
    .name = input.title
    [input.title] = None
    .add_child (title)
    [input.title] = title

   collapse_data
   input.collapse != '':
    k in po_m.collapses:
     k.display_name == input.collapse and k.title == input.title and k.tab == input.tab:
      = k
   collapse_data and ! collapses.has (collapse_data):
    collapse: Collapse = preload ('res://scene/editor/collapse.tscn').instantiate ()
    .name = input.collapse
    uncollapse_all:
     .collapsed = False
    .collapse_data = collapse_data
    input.title != '' and titles.has (input.title):
     last_collapse = None
     titles_last_collapse.has (input.title):
      = titles_last_collapse [input.title]
     last_collapse == None:
      [input.title].add_sibling (collapse)
     :
      .add_sibling (collapse)
     [input.title] = collapse
    :
     .add_child (collapse)
    [collapse_data] = collapse

   input is InputData and collapse_data == None:
    input_hud_packed = input.get_packed_hud_input ()
    input_hud_packed:
     input_hud = input_hud_packed.instantiate ()
     .input_data = input
     .add_child (input_hud)
 cont.get_child_count () == 0:
  label: = Label.new ()
  .text = 'Unavailable for this object'
  .horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
  .vertical_alignment = VERTICAL_ALIGNMENT_CENTER
  .size_flags_horizontal = Label.SIZE_EXPAND_FILL
  .size_flags_vertical = Label.SIZE_EXPAND_FILL
  .add_child (label)
 cont


 func sort_input (a, b):
 a.order == b.order:
  a.sub_order < b.sub_order
 a.order < b.order