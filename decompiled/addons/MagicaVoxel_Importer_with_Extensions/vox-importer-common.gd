const VoxFile = preload ('./VoxFile.gd');

 VoxData = preload ('./VoxFormat/VoxData.gd');
 VoxNode = preload ('./VoxFormat/VoxNode.gd');
 VoxMaterial = preload ('./VoxFormat/VoxMaterial.gd');
 VoxLayer = preload ('./VoxFormat/VoxLayer.gd');
 CulledMeshGenerator = preload ('./CulledMeshGenerator.gd');
 GreedyMeshGenerator = preload ('./GreedyMeshGenerator.gd');

 debug_file = False;
 debug_models = False;

 fileKeyframeIds = [];

 import (source_path, destination_path, options, _platforms, _gen_files):
 scale = 0.1
 options.Scale:
  = float (options.Scale)
 greedy = True
 options.has ('GreedyMeshGenerator'):
  = bool (options.GreedyMeshGenerator)
 snaptoground = False
 options.has ('SnapToGround'):
  = bool (options.SnapToGround)
 mergeKeyframes = False
 options.has ('FirstKeyframeOnly'):
  = not bool (options.FirstKeyframeOnly)


 file = FileAccess.open (source_path, FileAccess.READ)

 file == None:
  FileAccess.get_open_error ()

 identifier = PackedByteArray ([file.get_8 (), file.get_8 (), file.get_8 (), file.get_8 ()]).get_string_from_ascii ()
 version = file.get_32 ()
 ('Importing: ', source_path, ' (scale: ', scale, ', file version: ', version, ', greedy mesh: ', greedy, ', snap to ground: ', snaptoground, ')');

 vox = VoxData.new ();
 identifier == 'VOX ':
  voxFile = VoxFile.new (file);
  voxFile.has_data_to_read ():
   (vox, voxFile);
 = None

 .sort ()

 voxel_data = unify_voxels (vox, mergeKeyframes);
 meshes = []
 keyframeVoxels in voxel_data:
  greedy:
   .append (GreedyMeshGenerator.new ().generate (vox, voxel_data [keyframeVoxels], scale, snaptoground))
  :
   .append (CulledMeshGenerator.new ().generate (vox, voxel_data [keyframeVoxels], scale, snaptoground))
 meshes

 string_to_vector3 (input: String) -> Vector3:
 data = input.split_floats (' ');
 Vector3 (data [0], data [1], data [2]);

 byte_to_basis (data: int):
 x_ind = ((data >> 0) & 3);
 y_ind = ((data >> 2) & 3);
 indexes = [0, 1, 2];
 .erase (x_ind);
 .erase (y_ind);
 z_ind = indexes [0];
 x_sign = 1 if ((data >> 4) & 1) == 0 else -1;
 y_sign = 1 if ((data >> 5) & 1) == 0 else -1;
 z_sign = 1 if ((data >> 6) & 1) == 0 else -1;
 result = Basis ();
 .x [0] = x_sign if x_ind == 0 else 0;
 .x [1] = x_sign if x_ind == 1 else 0;
 .x [2] = x_sign if x_ind == 2 else 0;

 .y [0] = y_sign if y_ind == 0 else 0;
 .y [1] = y_sign if y_ind == 1 else 0;
 .y [2] = y_sign if y_ind == 2 else 0;

 .z [0] = z_sign if z_ind == 0 else 0;
 .z [1] = z_sign if z_ind == 1 else 0;
 .z [2] = z_sign if z_ind == 2 else 0;
 result;

 read_chunk (vox: VoxData, file: VoxFile):
 chunk_id = file.get_string (4);
 chunk_size = file.get_32 ();
 childChunks = file.get_32 ()

 .set_chunk_size (chunk_size);
 chunk_id:
  :
   .current_index += 1;
   model = vox.get_model ();
   x = file.get_32 ();
   y = file.get_32 ();
   z = file.get_32 ();
   .size = Vector3 (x, y, z);
   debug_file: print ('SIZE ', model.size);
  :
   model = vox.get_model ();
   debug_file: print ('XYZI');
   _i in range (file.get_32 ()):
    x = file.get_8 ()
    y = file.get_8 ()
    z = file.get_8 ()
    c = file.get_8 ()
    voxel = Vector3 (x, y, z)
    .voxels [voxel] = c - 1
    debug_file && debug_models: print ('\t', voxel, ' ', c - 1);
  :
   .colors = []
   _i in range (256):
    r = float (file.get_8 () / 255.0)
    g = float (file.get_8 () / 255.0)
    b = float (file.get_8 () / 255.0)
    a = float (file.get_8 () / 255.0)
    .colors.append (Color (r, g, b, a))
  :
   node_id = file.get_32 ();
   attributes = file.get_vox_dict ();
   node = VoxNode.new (node_id, attributes);
   .nodes [node_id] = node;

   child = file.get_32 ();
   .child_nodes.append (child);

   .get_32 ();
   .layerId = file.get_32 ();
   num_of_frames = file.get_32 ();

   debug_file:
    ('nTRN[', node_id, '] -> ', child);
    (! attributes.is_empty ()): print ('\t', attributes);
   num_of_frames > 0:
    .transforms = {};
   _frame in range (num_of_frames):
    keyframe = 0;
    newTransform = {'position': Vector3 (), 'rotation': Basis ()};
    frame_attributes = file.get_vox_dict ();
    (frame_attributes.has ('_f')):
     = int (frame_attributes ['_f']);
    (frame_attributes.has ('_t')):
     trans = frame_attributes ['_t'];
     .position = string_to_vector3 (trans);
     debug_file: print ('\tT: ', newTransform.position);
    (frame_attributes.has ('_r')):
     rot = frame_attributes ['_r'];
     .rotation = byte_to_basis (int (rot)).inverse ();
     debug_file: print ('\tR: ', newTransform.rotation);
    .transforms [keyframe] = newTransform;
    not fileKeyframeIds.has (keyframe):
     .append (keyframe);
  :
   node_id = file.get_32 ();
   attributes = file.get_vox_dict ();
   node = VoxNode.new (node_id, attributes);
   .nodes [node_id] = node;

   num_children = file.get_32 ();
   _c in num_children:
    .child_nodes.append (file.get_32 ());
   debug_file:
    ('nGRP[', node_id, '] -> ', node.child_nodes);
    (! attributes.is_empty ()): print ('\t', attributes);
  :
   node_id = file.get_32 ();
   attributes = file.get_vox_dict ();
   node = VoxNode.new (node_id, attributes);
   .nodes [node_id] = node;

   num_models = file.get_32 ();
   _i in range (num_models):
    keyframe = 0;
    modelId = file.get_32 ();
    model_attributes = file.get_vox_dict ();
    (model_attributes.has ('_f')):
     = int (model_attributes ['_f']);
    .models [keyframe] = modelId;
    not fileKeyframeIds.has (keyframe):
     .append (keyframe);
   debug_file:
    ('nSHP[', node_id, '] -> ', node.models);
    (! attributes.is_empty ()): print ('\t', attributes);
  :
   material_id = file.get_32 () - 1;
   properties = file.get_vox_dict ();
   .materials [material_id] = VoxMaterial.new (properties);
   debug_file:
    ('MATL ', material_id);
    ('\t', properties);
  :
   layer_id = file.get_32 ();
   attributes = file.get_vox_dict ();
   isVisible = True;
   '_hidden' in attributes and attributes ['_hidden'] == '1':
    = False;
   layer = VoxLayer.new (layer_id, isVisible);
   .layers [layer_id] = layer;
  :
   debug_file: print (chunk_id);
 .read_remaining ();

 unify_voxels (vox: VoxData, mergeKeyframes: bool):
 node = vox.nodes [0];
 layeredVoxelData = get_layeredVoxels (node, vox, -1, mergeKeyframes)
 layeredVoxelData.getDataMergedFromLayers ();

 LayeredVoxelData:
 data_keyframed_layered = {};

 combine (keyframeId, layerId, model):

  not keyframeId in data_keyframed_layered:
   [keyframeId] = {}
  not layerId in data_keyframed_layered [keyframeId]:
   [keyframeId] [layerId] = {}

  offset = (model.size / 2.0).floor ();
  voxel in model.voxels:
   [keyframeId] [layerId] [voxel - offset] = model.voxels [voxel];

 combine_data (other):
  keyframeId in other.data_keyframed_layered:
   not keyframeId in data_keyframed_layered:
    [keyframeId] = {}
   layerId in other.data_keyframed_layered [keyframeId]:
    not layerId in data_keyframed_layered [keyframeId]:
     [keyframeId] [layerId] = {}
    voxel in other.data_keyframed_layered [keyframeId] [layerId]:
     [keyframeId] [layerId] [voxel] = (
      .data_keyframed_layered [keyframeId] [layerId] [voxel]);

 transform (transforms):
  new_data = {};
  keyframeId in data_keyframed_layered:
   [keyframeId] = {}
   transform = get_input_for_keyframe (keyframeId, transforms);
   layerId in data_keyframed_layered [keyframeId]:
    [keyframeId] [layerId] = {}
    voxel in data_keyframed_layered [keyframeId] [layerId]:
     half_step = Vector3 (0.5, 0.5, 0.5);
     new_voxel = (
      transform.rotation * voxel + half_step - half_step).floor () +
      .position);
     [keyframeId] [layerId] [new_voxel] = (
      [keyframeId] [layerId] [voxel]);
  = new_data;

 getDataMergedFromLayers ():

  result = {};
  keyframeId in data_keyframed_layered:
   [keyframeId] = {}

   layerIds = data_keyframed_layered [keyframeId].keys ();
   .sort ();
   layerId in layerIds:
    voxel in data_keyframed_layered [keyframeId] [layerId]:
     [keyframeId] [voxel] = data_keyframed_layered [keyframeId] [layerId] [voxel];

  result;

 func get_input_for_keyframe (focusKeyframeId, inputCollection):
  inputKeyframeIds = inputCollection.keys ();
  .sort ();
  .reverse ();
  result = inputKeyframeIds.back ();
  inputKeyframeId in inputKeyframeIds:
   inputKeyframeId <= focusKeyframeId:
    = inputKeyframeId;
    ;
  inputCollection [result];


 get_layeredVoxels (node: VoxNode, vox: VoxData, layerId: int, mergeKeyframes: bool):
 result = LayeredVoxelData.new ();


 node.layerId in vox.layers:
  vox.layers [node.layerId].isVisible:
   = node.layerId;
  :
   result;


 mergeKeyframes:
  model_index in node.models:
   modelId = node.models [model_index];
   model = vox.models [modelId];
   .combine (0, layerId, model);
 node.models.size () > 0:
  fileKeyframeId in fileKeyframeIds:
   frameModelId = LayeredVoxelData.get_input_for_keyframe (fileKeyframeId, node.models);
   model = vox.models [frameModelId];
   .combine (fileKeyframeId, layerId, model);


 child_index in node.child_nodes:
  child = vox.nodes [child_index];
  child_data = get_layeredVoxels (child, vox, layerId, mergeKeyframes);
  .combine_data (child_data);


 .transform (node.transforms);

 result;