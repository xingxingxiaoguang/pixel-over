extends Object

 PixelOverClipBoard

 TYPE {
 ,
 


 from_project

 po_manager

 to_po_manager

 data: Dictionary

 from_anims: = []: set = set_from_anims
 animations_data: = {}
 to_anims: = []

 input: InputData
 sub_track_idx: = -1

 copy_map: = {}

 type: int = TYPE.copy

 set_po_manager (new_type: TYPE, new_from_project, new_po_manager):
 = new_type
 = new_from_project
 = new_po_manager
 new_po_manager:
  = new_po_manager.get_inputs_dictionary_data ()

 set_animation_track (new_type: TYPE, new_from_anim: PixelOverAnimation, new_po_manager, new_input: InputData, new_sub_track_idx: = -1):
 = new_type
 = [new_from_anim]
 = new_po_manager
 = new_input
 = new_sub_track_idx

 animations_data.has (new_from_anim):
  [new_from_anim] ['inputs_tracks'] = new_from_anim.get_tracks_dictionary_data ([new_po_manager], [new_input], sub_track_idx)

 set_from_anims (new_from_anims: Array):
 = new_from_anims
 a in from_anims:
  [a] = a.get_inputs_dictionary_data ()

 duplicate ():
 new_clipboard = get_script ().new ()
 .from_project = from_project
 .po_manager = po_manager
 .to_po_manager = to_po_manager
 .from_anims = from_anims
 .to_anims = to_anims
 .input = input
 .type = type
 .data = data
 .copy_map = copy_map
 new_clipboard