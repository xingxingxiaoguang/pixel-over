class_name DbMaterial

 inputs: Dictionary = {
 : {
  : {
   : ['material']
  
 ,
 : {
  : 'Transparency',
  : 'Transparency',
  : 'material_transparency_tooltip',
  : 0,
  : {
   : [{'text': 'Disabled', 'value': BaseMaterial3D.TRANSPARENCY_DISABLED}, {'text': 'Alpha', 'value': BaseMaterial3D.TRANSPARENCY_ALPHA}, {'text': 'Alpha Scissor', 'value': BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR}],
   : True,
  
 ,
 :
  'from_id': 'material_specular',
  : 'Threshold',
  : 'material_transparency_threshold_tooltip',
  : 0.98,
  : 'Transparency',
  : '',
  : {
   : False
  },
 : {
  : 'Face cull mode',
  : 'Transparency',
  : 'material_cull_mode_tooltip',
  : StandardMaterial3D.CULL_BACK,
  : {
   : True,
   : [{'text': 'Back', 'value': StandardMaterial3D.CULL_BACK}, {'text': 'Front', 'value': StandardMaterial3D.CULL_FRONT}, {'text': 'Disabled', 'value': StandardMaterial3D.CULL_DISABLED}]
  
 ,
 : {
  : 'Lighting',
  : 'Base',
  : 'material_lighting_tooltip',
  : StandardMaterial3D.DIFFUSE_BURLEY,
  : {
   : True,
   : 1,
   : [{'text': 'None', 'value': -1}, {'text': 'Burley', 'value': StandardMaterial3D.DIFFUSE_BURLEY}, {'text': 'Lambert', 'value': StandardMaterial3D.DIFFUSE_LAMBERT}, {'text': 'Toon', 'value': StandardMaterial3D.DIFFUSE_TOON}]
  
 ,
 :
  'input_name': 'Color',
  : 'material_albedo_color_tooltip',
  : Color.WHITE,
  : {
   : True
  ,
  : 'Base'},
 :
  'input_name': 'Texture',
  : 'material_albedo_texture_tooltip',
  : {
   : 7,
   : True,
   : True
  ,
  : 'Base'},
 :
  'input_name': 'Enable',
  : 'material_vertex_color_tooltip',
  : False,
  : {
   : True
  ,
  : 'Vertex Color',
  : ''},
 :
  'input_name': 'Specular',
  : 'material_specular_tooltip',
  : 0.5,
  : {
   : 0,
   : 1,
   : False,
   : False,
   : 0,
   : True
  ,
  : 'Metallic',
  : 'ORM'},
 :
  'input_name': 'Enabled',
  : 'material_normal_map_tooltip',
  : False,
  : {
   : True
  ,
  : 'Normal Map',
  : 'Map'},
 :
  'input_name': 'Scale',
  : 'material_normal_map_scale_tooltip',
  : False,
  : {
   : -10,
   : 10,
   : True,
   : True,
   : 0,
   : True,
   : False
  ,
  : 'Normal Map',
  : 'Map'},
 :
  'input_name': 'Texture',
  : 'material_normal_map_texture_tooltip',
  : {
   : [{'icon': Global.img_icon, 'text': 'Generate from image', 'metadata': 'generate_from_image'}],

   : 7,
   : True,
   : False,
   : True
  ,
  : 'Normal Map',
  : 'Map'},
 :
  'from_id': 'material_specular',
  : 'Metallic',
  : 'material_metallic_tooltip',
  : 0,
  : 'Metallic',
  : 'ORM'},
 :
  'input_name': 'Texture',
  : 'material_orm_texture_tooltip',
  : {
   : 7,
   : True,
   : True
  ,
  : 'Metallic',
  : 'ORM'},
 :
  'input_name': 'Texture Channel',
  : 'material_texture_channel_tooltip',
  : {
   : [{'text': 'Red', 'value': StandardMaterial3D.TEXTURE_CHANNEL_RED}, {'text': 'Blue', 'value': StandardMaterial3D.TEXTURE_CHANNEL_BLUE}, {'text': 'Green', 'value': StandardMaterial3D.TEXTURE_CHANNEL_GREEN}, {'text': 'Alpha', 'value': StandardMaterial3D.TEXTURE_CHANNEL_ALPHA}, {'text': 'Gray', 'value': StandardMaterial3D.TEXTURE_CHANNEL_GRAYSCALE}],
   : True
  ,
  : 'Metallic',
  : 'ORM'},
 :
  'from_id': 'material_specular',
  : 'Roughness',
  : 'material_roughness_tooltip',
  : 0.5,
  : 'Roughness',
  : 'ORM'},
 :
  'input_name': 'Texture',
  : 'material_orm_texture_tooltip',
  : {
   : 7,
   : True,
   : True
  ,
  : 'Roughness',
  : 'ORM'},
 :
  'from_id': 'material_metallic_texture_channel',
  : 'Roughness',
  : 'ORM'},
 :
  'input_name': 'Enabled',
  : 'material_ambient_occlusion_tooltip',
  : False,
  : {
   : True
  ,
  : 'Ambient Occlusion',
  : 'ORM'},
 :
  'from_id': 'material_specular',
  : 'Strength',
  : 'material_ambient_occlusion_strengh_tooltip',
  : 0,
  : 'Ambient Occlusion',
  : 'ORM'},
 :
  'input_name': 'Texture',
  : 'material_ambient_occlusion_texture_tooltip',
  : {
   : 7,
   : True,
   : True
  ,
  : 'Ambient Occlusion',
  : 'ORM'},
 :
  'from_id': 'material_metallic_texture_channel',
  : 'Ambient Occlusion',
  : 'ORM'},

 :
  'input_name': 'Enabled',
  : '',
  : False,
  : {
   : True,
   : False
  ,
  : 'material_emission'},
 :
  'from_id': 'material_specular',
  : 'Color',
  : '',
  : Color.BLACK,
  : {
   : True,
   : False
  ,
  : 'material_emission',
  : ''},
 :
  'from_id': 'material_specular',
  : 'Multiplier',
  : '',
  : 1,
  : {
   : 0,
   : 10,
   : True,
   : False,
   : 0,
   : True,
   : False
  ,
  : 'material_emission',
  : ''},
 :
  'input_name': 'Texture',
  : '',
  : {
   : 7,
   : False,
   : True,
   : True
  ,
  : 'material_emission'},

 :
  'input_name': 'Enabled',
  : 'material_height_tooltip',
  : False,
  : {
   : True
  ,
  : 'Height',
  : 'Map'},
 :
  'from_id': 'material_normal_map_scale',
  : 'Scale',
  : 'material_height_scale_tooltip',
  : 0.05,
  : 'Height',
  : 'Map'},
 :
  'input_name': 'Texture',
  : 'material_height_texture_tooltip',
  : {
   : [{'icon': Global.img_icon, 'text': 'Generate from image', 'metadata': 'generate_from_image'}],

   : 7,
   : False,
   : True,
   : True
  ,
  : 'Height',
  : 'Map'},

 :
  'input_name': 'Scale',
  : 'material_uv_scale_tooltip',
  : 1,
  : {
   : True,
   : 0,
   : 1,
   : True,
   : True,
   : 0,
   : False,
   : True
  ,
  : 'UV'},
 :
  'from_id': 'material_uv_scale',
  : 'Offset',
  : 'material_uv_offset_tooltip',
  : 0,
  : {
   : False
  ,
  : 'UV',
  : ''
  ,

 : {
  : 'Billboard',
  : 'material_billboard_tooltip',
  : StandardMaterial3D.BILLBOARD_DISABLED,
  : {
   : True,
   : [{'text': 'Disabled', 'value': StandardMaterial3D.BILLBOARD_DISABLED}, {'text': 'Enabled', 'value': StandardMaterial3D.BILLBOARD_ENABLED}, {'text': 'Y-Billboard', 'value': StandardMaterial3D.BILLBOARD_FIXED_Y}]


  ,
  : 'Billboard'
 ,
 : {
  : 'Keep Scale',
  : 'material_billboard_keep_scale_tooltip',
  : False,
  : {
   : True
  ,
  : 'Billboard'
 ,

 : {
  : 'Receive',
  : 'material_shadows_tooltip',
  : True,
  : {
   : True
  ,
  : 'Shadows'
 ,
 : {
  : 'To opacity',
  : '',
  : False,
  : {
   : True,
   : False
  ,
  : 'Shadows'
 ,
