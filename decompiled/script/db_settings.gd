class_name DbSettings

 inputs: Dictionary = {

: {
 : 'General',
 : 'Home page',
 : 'Files',
 : 'Open Folder',
 : 'files_open_folder_tooltip',
 : PixelOverFile._get_app_folder (),
 : {
  : FileDialog.FILE_MODE_OPEN_DIR
 
,
: {
 : 'General',
 : 'Home page',
 : 'Files',
 : 'Last selected',
 : 'files_open_folder_last_selected_tooltip',
 : True
,
: {
 : 'General',
 : 'Home page',
 : 'Recent',
 : 'Items',
 : 'files_recent_items_tooltip',
 : 25,
 : {
  : 1,
  : 100
 
,
: {
 : 'General',
 : 'Export',
 : 'Output folder',
 : 'Default output folder',
 : 'export_output_folder_mode_tooltip',
 : 0,
 : {
  : [{'text': 'Opened file folder', 'value': 0}, {'text': 'Custom', 'value': 1}]

 
,
: {
 : 'General',
 : 'Export',
 : 'Output folder',
 : 'Custom folder',
 : 'export_output_folder_tooltip',
 : '',
 : False,
 : {
  : FileDialog.FILE_MODE_OPEN_DIR,
  : 'error_file_not_found'
 
,
: {
 : 'General',
 : 'Application',
 : 'Backup files',
 : 'Backup',
 : 'backup_enabled_tooltip',
 : True
,
: {
 : 'General',
 : 'Application',
 : 'Backup files',
 : 'Backup every',
 : 'backup_actions_tooltip',
 : 5,
 : {
  : 1,
  : 20,
  : True,
  : 'Actions'
 
,
: {
 : 'General',
 : 'Application',
 : 'Backup files',
 : 'Keep backup for',
 : 'backup_keep_tooltip',
 : 7,
 : {
  : 1,
  : 30,
  : True,
  : 'Days'
 
,
: {
 : 'General',
 : 'Application',
 : 'Processor',
 : 'Low Mode',
 : 'app_processor_low_tooltip',
 : True
,
: {
 : 'General',
 : 'Application',
 : 'Processor',
 : 'Sleeping Time',
 : 'app_processor_sleep_tooltip',
 : 6900,
 : {
  : 1,
  : True,
  : False,
  : 'Usec'
 
,
: {
 : 'General',
 : 'Alert message',
 : 'Unsaved file',
 : 'For new project',
 : 'alert_unsaved_image_tooltip',
 : True
,
: {
 : 'General',
 : 'Alert message',
 : 'Unsaved file',
 : 'For current project',
 : 'alert_unsaved_project_tooltip',
 : True
,
: {
 : 'General',
 : 'Alert message',
 : 'General',
 : 'To report an issue',
 : '',
 : True,
 : {
  : False
 
,
: {
 : 'Interface',
 : 'GUI',
 : 'Localization',
 : 'Language',
 : 'language_tooltip',
 : OS.get_locale (),
 : {
  : [{'text': 'English', 'value': 'en'},
  'text': 'Español', 'value': 'es'},
  'text': 'Français', 'value': 'fr'},
  'text': 'Português', 'value': 'pt'},
  'text': 'Русский', 'value': 'ru'},
  'text': '日本語', 'value': 'ja'},
  'text': '한국어', 'value': 'ko'},
  'text': '中文', 'value': 'zh'},
  
 ,
 : {
  : {
   : 16,
   : 16,
   : 16
  
 
,
: {
 : 'Interface',
 : 'GUI',
 : 'Display',
 : 'Scale',
 : '',
 : 0,
 : {
  : [{'text': 'Auto', 'value': 0},
  'text': 'Custom', 'value': 1}
  
 ,
,
: {
 : 'Interface',
 : 'GUI',
 : 'Display',
 : '',
 : '',
 : snapped (Global.get_screen_scale () * 100.0, 100.0),
 : {
  : 100,
  : snapped (Global.get_screen_scale () * 100.0, 100.0) + 100.0,
  : 25,
  : '%'
 ,
,
: {
 : 'Interface',
 : 'GUI',
 : 'Display',
 : 'Show PixelOver version',
 : True,
 : '',
 : {
  : False
 
,
: {
 : 'Interface',
 : 'GUI',
 : 'Dialog',
 : 'File dialog',
 : '',
 : True,
 : {
  : 'Use native'
 
,

: {
 : 'Interface',
 : 'GUI',
 : 'Display',
 : 'Window',
 : 'interface_window_tooltip',
 : {},
 : False
,
: {
 : 'Interface',
 : 'GUI',
 : 'Dialog',
 : 'Multi windows',
 : '',
 : True,
 : {
  : 'change_need_restart',
 
,
: {
 : 'Interface',
 : 'Theme',
 : 'Preset',
 : 'Type',
 : 0,
 : {
  : [{'text': 'Blue', 'value': 0},
  'text': 'Dark', 'value': 1}, {'text': 'theme_light', 'value': 2},]


 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Primary',
 : Color ('#41a6f6'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Warning',
 : Color ('#ffcb6b'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Danger',
 : Color ('#ff4d4d'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Text',
 : Color ('#ccced3'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Lightest',
 : Color ('#8b9bb4'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Lighter',
 : Color ('#5a6988'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'theme_light',
 : Color ('#485673'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Normal',
 : Color ('#333c57'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Dark',
 : Color ('#262b44'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Darker',
 : Color ('#202338'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Theme',
 : 'Advanced Colors',
 : 'Darkest',
 : Color ('#1a1c2c'),
 : {
  : False
 ,
,
: {
 : 'Interface',
 : 'Elements',
 : 'Item List',
 : 'Line space',
 : 'theme_tree_vseparation_tooltip',
 : 2,
 : {
  : 0,
  : 10,
  : 'px'
 ,
,
: {
 : 'Interface',
 : 'Elements',
 : 'Input',
 : 'Auto step decimals',
 : '',
 : True,
,
: {
 : 'Interface',
 : 'Elements',
 : 'Input',
 : 'Max displayed decimals',
 : '',
 : 2,
 : {
  : 0,
  : 6
 ,
,
: {
 : 'Interface',
 : 'Elements',
 : 'Input',
 : 'Per axis reset button',
 : '',
 : True,
,
: {
 : 'Interface',
 : 'Elements',
 : 'Input',
 : 'Per axis animation button',
 : '',
 : True,
,
: {
 : 'Shortcuts',
 : 'General',
 : 'File',
 : 'New...',
 : Global.shortcut (KEY_N),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'File',
 : 'Open...',
 : Global.shortcut (KEY_O),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'File',
 : 'Open Sprite Sheet',
 : Global.shortcut (KEY_O, True, False),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'File',
 : 'Paste',
 : Global.shortcut (KEY_V),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'File',
 : 'Exit PixelOver',
 : Global.shortcut (KEY_Q),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Project',
 : 'Save',
 : Global.shortcut (KEY_S),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Project',
 : 'Save As',
 : Global.shortcut (KEY_S, True, True),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Project',
 : 'Export...',
 : Global.shortcut (KEY_E),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Project',
 : 'Resize Canvas...',
 : Global.shortcut (KEY_C, False, False),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Project',
 : 'Undo',
 : Global.shortcut (KEY_Z),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Project',
 : 'Redo',
 : Global.shortcut (KEY_Y),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Project',
 : 'Close',
 : Global.shortcut (KEY_W),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Shader',
 : 'Open',
 : Global.shortcut (KEY_O, False, False, True),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Shader',
 : 'Save',
 : Global.shortcut (KEY_S, False, False, True),
,
: {
 : 'Shortcuts',
 : 'General',
 : 'Shader',
 : 'Save As',
 : Global.shortcut (KEY_S, False, True, True),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Select tool',
 : 'select_tool_tooltip',
 : Global.shortcut (KEY_Q, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Select tool',
 : 'select_tool_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Hand tool',
 : 'hand_tool_tooltip',
 : Global.shortcut (KEY_H, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Hand tool',
 : Global.shortcut (KEY_SPACE, False, False),
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Hand tool',
 : None,
 : {
  : 'Instant'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Set parent tool',
 : 'set_parent_tooltip',
 : Global.shortcut (KEY_P, False, True),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Set parent tool',
 : 'set_parent_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create shape tool',
 : 'create_shape_tooltip',
 : Global.shortcut (KEY_R, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create shape tool',
 : 'create_shape_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create bezier shape tool',
 : 'create_bezier_tooltip',
 : None,
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create bezier shape tool',
 : 'create_bezier_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create line tool',
 : 'create_line_tooltip',
 : None,
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create line tool',
 : 'create_line_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create 3D shape tool',
 : 'create_shape3d_tooltip',
 : Global.shortcut (KEY_R, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create 3D shape tool',
 : 'create_shape3d_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create 3D container tool',
 : 'create_container3d_tooltip',
 : Global.shortcut (KEY_C, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create 3D container tool',
 : 'create_container3d_tooltip',
 : None,
 : {
  : 'Hold'
 
,

: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create text tool',
 : 'create_text_tooltip',
 : None,
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create text tool',
 : 'create_text_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create bone tool',
 : 'create_bone_tooltip',
 : Global.shortcut (KEY_B, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Create bone tool',
 : 'create_bone_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Transform tool',
 : 'transform_tool_tooltip',
 : Global.shortcut (KEY_T, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Transform tool',
 : 'transform_tool_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Deform tool',
 : 'deform_tool_tooltip',
 : Global.shortcut (KEY_D, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Deform tool',
 : 'deform_tool_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Drawing tool',
 : 'draw_tool_tooltip',
 : Global.shortcut (KEY_P, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Main Tools',
 : 'Drawing tool',
 : 'draw_tool_tooltip',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Transform tool',
 : 'Ratio Lock',
 : Global.shortcut (KEY_SHIFT, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Transform tool',
 : '3D Ratio Lock',
 : Global.shortcut (KEY_SHIFT, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Transform tool',
 : 'Hide Pivot',
 : Global.shortcut (KEY_ALT, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Transform tool',
 : 'Center Resize',
 : Global.shortcut (KEY_CTRL, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Bone tool',
 : 'Rotation Lock',
 : Global.shortcut (KEY_CTRL, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Transform subtool',
 : 'Center selection',
 : Global.shortcut (KEY_F, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Top view',
 : Global.shortcut (KEY_KP_7, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Bottom view',
 : Global.shortcut (KEY_KP_7),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Left view',
 : Global.shortcut (KEY_KP_3),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Right view',
 : Global.shortcut (KEY_KP_3, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Front view',
 : Global.shortcut (KEY_KP_1),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Back view',
 : Global.shortcut (KEY_KP_1, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Toggle view mode',
 : Global.shortcut (KEY_KP_5, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Rotate left',
 : Global.shortcut (KEY_KP_4, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Rotate right',
 : Global.shortcut (KEY_KP_6, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Rotate top',
 : Global.shortcut (KEY_KP_8, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Rotate bottom',
 : Global.shortcut (KEY_KP_2, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Preset',
 : Global.shortcut (KEY_KP_1, False, False, True)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Preset',
 : Global.shortcut (KEY_KP_2, False, False, True)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Camera3D subtool',
 : 'Preset',
 : Global.shortcut (KEY_KP_3, False, False, True)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Pencil tool',
 : 'pencil_tool_tooltip',
 : Global.shortcut (KEY_P, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Pencil tool',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Increment brush size',
 : Global.shortcut (KEY_KP_ADD, False, False)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Decrement brush size',
 : Global.shortcut (KEY_KP_SUBTRACT, False, False)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Mouse wheel change brush size',
 : Global.shortcut (KEY_CTRL, False, False)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Eraser tool',
 : 'eraser_tool_tooltip',
 : Global.shortcut (KEY_E, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Eraser tool',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Bucket tool',
 : 'bucket_tool_tooltip',
 : Global.shortcut (KEY_G, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Bucket tool',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Magic wand tool',
 : 'magic_wand_tool_tooltip',
 : Global.shortcut (KEY_W, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Magic wand tool',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Lasso tool',
 : 'lasso_tool_tooltip',
 : Global.shortcut (KEY_L, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Lasso tool',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Selection tool',
 : 'selection_tool_tooltip',
 : Global.shortcut (KEY_M, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Selection tool',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Selection substract',
 : '',
 : Global.shortcut (KEY_SHIFT, False, False, True),
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Selection add',
 : '',
 : Global.shortcut (KEY_SHIFT, False, False),
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Selection intersect',
 : '',
 : Global.shortcut (KEY_SHIFT, False, True),
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Select All',
 : '',
 : Global.shortcut (KEY_A)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Select used area',
 : '',
 : Global.shortcut (KEY_A, True)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Deselect',
 : '',
 : Global.shortcut (KEY_D)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Inverse',
 : '',
 : Global.shortcut (KEY_I, True)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Color picker tool',
 : 'color_picker_tool_tooltip',
 : Global.shortcut (KEY_I, False, False),
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Color picker tool',
 : Global.shortcut (KEY_ALT, False, False),
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Crop tool',
 : 'crop_tool_tooltip',
 : None,
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Crop tool',
 : None,
 : {
  : 'Hold'
 
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Reset crop',
 : '',
 : Global.shortcut (KEY_A)
,
: {
 : 'Shortcuts',
 : 'Tools',
 : 'Drawing subtool',
 : 'Auto crop',
 : '',
 : Global.shortcut (KEY_A, True)
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'General',
 : 'Deselect all',
 : Global.shortcut (KEY_ESCAPE, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'General',
 : 'Switch rest/pose',
 : Global.shortcut (KEY_TAB),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'General',
 : 'Zoom in',
 : Global.shortcut (KEY_KP_ADD),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'General',
 : 'Zoom out',
 : Global.shortcut (KEY_KP_SUBTRACT),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Add',
 : Global.shortcut (KEY_A, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Move',
 : Global.shortcut (KEY_M),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Rename',
 : Global.shortcut (KEY_R),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Duplicate',
 : Global.shortcut (KEY_D),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Cut',
 : Global.shortcut (KEY_X),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Copy',
 : Global.shortcut (KEY_C),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Paste',
 : Global.shortcut (KEY_V),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Delete',
 : Global.shortcut (KEY_DELETE, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Objects',
 : 'Select All',
 : Global.shortcut (KEY_A),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Palette',
 : 'Color picker tool',
 : Global.shortcut (KEY_I, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Palette',
 : 'Color Add',
 : Global.shortcut (KEY_A, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Palette',
 : 'Color Copy',
 : Global.shortcut (KEY_C),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Palette',
 : 'Color Paste',
 : Global.shortcut (KEY_V),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Palette',
 : 'Color Delete',
 : Global.shortcut (KEY_DELETE, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Inputs',
 : 'Integer Value',
 : 'Hold while sliding',
 : Global.shortcut (KEY_CTRL, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Play',
 : Global.shortcut (KEY_SPACE, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Rewind',
 : Global.shortcut (KEY_LEFT, True, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Previous Key',
 : Global.shortcut (KEY_DOWN, True, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Next Key',
 : Global.shortcut (KEY_UP, True, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Cut Track',
 : Global.shortcut (KEY_X),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Copy Track',
 : Global.shortcut (KEY_C),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Paste Track',
 : Global.shortcut (KEY_V),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Delete Track',
 : Global.shortcut (KEY_DELETE),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Add Key',
 : Global.shortcut (KEY_A, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Add Key Double Click',
 : True,
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Duplicate Key',
 : Global.shortcut (KEY_D),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Delete Key',
 : Global.shortcut (KEY_DELETE, False, False),
,
: {
 : 'Shortcuts',
 : 'Editor',
 : 'Animation',
 : 'Rescale the graph',
 : Global.shortcut (KEY_F),
,
: {
 : 'Project',
 : 'Interface',
 : 'Layout',
 : 'Update',
 : '',
 : True,
 : {
  : 'from_project_checkbox_name'
 
,
: {
 : 'Project',
 : 'Interface',
 : 'Layout',
 : '',
 : '',
 : 0,
 : {
  : True,
  : True,
  : False
 
,
: {
 : 'layout_vsplit_left',
,
: {
 : 'layout_vsplit_left',
 : 275,
,
: {
 : 'layout_vsplit_left',
,
: {
 : 'layout_vsplit_left',
,

: {
 : 'Project',
 : 'Interface',
 : 'Layout',
 : 'Panels',
 : 'layout_panels_tooltip',
 : {},
 : False
,
: {
  : 'Type',
  : '',
  : 'Project',
  : 'Main View',
  : 'View',
  : 1,
  : {
   : False,
   : 'views',
   : False,
   : True
  
 ,
: {
 : 'Project',
 : 'Color',
 : 'Main View',
 : 'Background',
 : True,
 : {
  : 'From theme'
 
,
: {
 : 'Project',
 : 'Color',
 : 'window_color_tooltip',
 : 'Main View',
 : 'Background',
 : Color ('#262b44')
,
: {
 : 'Project',
 : True,
 : 'Show Checker',
 : 'enable_canvas_checker_tooltip',
 : 'Main View',
 : 'Checkered Background',
,
: {
 : 'Project',
 : 'Fit Zoom',
 : 'canvas_checker_fit_zoom_tooltip',
 : 'Main View',
 : 'Checkered Background',
 : True
,
: {
 : 'Project',
 : 'Cell Size',
 : 'Main View',
 : 'Checkered Background',
 : Vector3 (16, 16, 1),
 : {
  : True,
  : 1,
  : 64,
  : True,
  : 'px'
 
, 'canvas_colors_theme': {
 : 'Project',
 : 'Colors',
 : 'Main View',
 : 'Checkered Background',
 : True,
 : {
  : 'From theme'
 
,
: {
 : 'Project',
  : 'Primary',
  : 'Main View',
  : 'Checkered Background',
  : Color ('#1a1c2c')
 ,
 : {
  : 'Project',
  : 'Secondary',
  : 'Main View',
  : 'Checkered Background',
  : Color ('#202338')
 ,

 : {
  : 'Project',
  : 'Show Axes',
  : '',
  : 'Main View',
  : 'Axes',
  : True
 , 'view_axes_color_theme': {
  : 'Project',
  : 'Axes Colors',
  : 'Main View',
  : 'Axes',
  : True,
  : {
   : 'From theme'
  
 ,
 : {
  : 'Project',
  : 'x-axis color',
  : 'Main View',
  : 'Axes',
  : Color ('#5a6988')
 ,
 : {
  : 'Project',
  : 'y-axis color',
  : 'Main View',
  : 'Axes',
  : Color ('#5a698864')
 ,
 : {
  : 'Project',
  : 'z-axis color',
  : 'Main View',
  : 'Axes',
  : Color ('#5a6988')
 ,

: {
 : 'Project',
 : 'Show Grid',
 : 'enable_grid_tooltip',
 : 'Main View',
 : 'Grid',
 : False
,
: {
 : 'Project',
 : 'Grid Size',
 : 'Main View',
 : 'Grid',
 : Vector3 (16, 16, 1),
 : {
  : True,
  : 1,
  : 64,
  : True,
  : 'px'
 
, 'view_grid_color_theme': {
 : 'Project',
 : 'Color',
 : 'Main View',
 : 'Grid',
 : True,
 : {
  : 'From theme'
 
, 'view_grid_color': {
 : 'Project',
 : 'Grid Color',
 : 'Main View',
 : 'Grid',
 : Color ('#333c5764')
,
: {
 : 'Project',
 : 'Snap',
 : 'snap_tooltip',
 : 'Main View',
 : 'Snaps',
 : True
, 'view_snap_grid': {
 : 'Project',
 : 'Snap to Grid',
 : 'snap_grid_tooltip',
 : 'Main View',
 : 'Snaps',
 : True
, 'view_snap_axes': {
 : 'Project',
 : 'Snap to Axes',
 : 'snap_axes_tooltip',
 : 'Main View',
 : 'Snaps',
 : True
, 'view_show_canvas': {
 : 'Project',
 : 'Show Canvas',
 : 'show_canvas_tooltip',
 : 'Main View',
 : 'Visibility',
 : True,
 : {
  : False
 
, 'view_show_bones': {
 : 'Project',
 : 'Show Bones',
 : 'show_bones_tooltip',
 : 'Main View',
 : 'Visibility',
 : True
, 'view_show_visual2d': {
 : 'Project',
 : 'Show Visual 2D',
 : 'show_visual2d_tooltip',
 : 'Main View',
 : 'Visibility',
 : True
, 'view_show_visual3d': {
 : 'Project',
 : 'Show Visual 3D',
 : 'show_visual3d_tooltip',
 : 'Main View',
 : 'Visibility',
 : True
, 'view_show_others': {
 : 'Project',
 : 'Show Other Objects',
 : 'show_others_tooltip',
 : 'Main View',
 : 'Visibility',
 : True
,
: {
 : 'Project',
 : 'Select Canvas',
 : 'select_canvas_tooltip',
 : 'Main View',
 : 'Selection',
 : True,
 : {
  : False
 
,
: {
 : 'Project',
 : 'Select Bones',
 : 'select_bones_tooltip',
 : 'Main View',
 : 'Selection',
 : True
,
: {
 : 'Project',
 : 'Select Visual 2D',
 : 'select_visual2d_tooltip',
 : 'Main View',
 : 'Selection',
 : True
,
: {
 : 'Project',
 : 'Select Visual 3D',
 : 'select_visual3d_tooltip',
 : 'Main View',
 : 'Selection',
 : True
,
: {
 : 'Project',
 : 'Select Other Objects',
 : 'select_others_tooltip',
 : 'Main View',
 : 'Selection',
 : True
, 'view_collapse_show_and_select': {
 : 'Project',
 : False,
 : {
  : False
 
, 'project_3d_meter_scale': {
 : 'Project',
 : 'Main View',
 : '3D',
 : 'Pixel/Meter Scale',
 : 32,
 : {'min_value': 1,
 : 64,
 : 'px=1m',
 : True,
  : True}
,

: {
 : 'Project',
 : 'Z Order',
 : 'project_zorder_low_z_first_tooltip',
 : 'Settings',
 : 'Low Z First',
 : False
,
: {
 : 'Project',
 : 'Z Order',
 : 'Settings',
 : 'Mode',
 : 0,
 : {'items': [{'text': 'Simple', 'value': 0}, {'text': 'Advanced', 'value': 1}]}
,
: {
 : 'Project',
 : 'Z Order',
 : 'Settings',
 : 'Auto increment',
 : 'project_zorder_autoincrement_tooltip',
 : 1,
 : {'min_value': -10,
 : 10,
 : True,
 : True,
 : False}
,
: {
 : 'Project',
 : 'Z Order',
 : 'Settings',
 : 'Arrows behavior',
 : 'project_zorder_arrows_behavior_tooltip',
 : 0,
 : {'items': [{'text': 'Swap objects', 'value': 0}, {'text': 'Custom increment', 'value': 1}],
 : False}
,
: {
 : 'Project',
 : 'Z Order',
 : 'Settings',
 : 'Custom increment',
 : 0,
 : {'min_value': 1,
 : 10,
 : True,
 : False}
,

: {
  : 'Project',
  : 'Size',
  : 'canvas_size_tooltip',
  : 'Canvas',
  : 'Transform',
  : Vector3 (512, 288, 0),
  : {'visible': False,
  : 2,
 : 64,
 : 'px',
 : True,
  : True}
 ,
 : {
  : 'Project',
  : 'Size',
  : 'canvas_max_size_tooltip',
  : 'Canvas',
  : 'Canvas Transform',
  : Vector3 (1024, 1024, 1),
  : {'min_value': 2,
   : 4096,
   : False,
   : 'high_canvas_res',
   : 'px',
   : True}
 ,
 : {
  : 'Project',
  : 'Auto',
  : 'canvas_fit_childs_tooltip',
  : 'Canvas',
  : 'Export Area',
  : True,
  : {
   : False
  
 ,
:
 'input_name': 'Origin',
 : 'object_pivot_tooltip',
 : 'Canvas Transform',
 : Vector2.ONE * 0.5,
 : {
  : False,
  : 'pivot'
 ,
 : 'Canvas',
 : 'Project'},

:
 'input_name': 'Custom Origin',
 : 'object_pivot_tooltip',
 : Vector2.ZERO,
 : {
  : False,
  : 0,
  : False,
  : 1,
  : False,
  : True,
  : True,
  : True,
  : 'px'
 ,
 : 'Canvas Transform',
 : 'Canvas',
 : 'Project'},
:
 'input_name': 'Horizontal Alignment',
 : 'settings_object_halign_tooltip',
 : 'Transform',
 : 1,
 : {
  : False,
  : False,
  : [{'text': 'Left', 'value': 0, 'icon': Global.align_h_left_icon}, {'text': 'Center', 'value': 1, 'icon': Global.align_h_center_icon}, {'text': 'Right', 'value': 2, 'icon': Global.align_h_right_icon}]


 ,
 : 'Canvas',
 : 'Project'},
:
 'input_name': 'Vertical Alignment',
 : 'settings_object_valign_tooltip',
 : 'Transform',
 : 4,
 : {
  : False,
  : False,
  : [{'text': 'Top', 'value': 3, 'icon': Global.align_v_top_icon}, {'text': 'Center', 'value': 4, 'icon': Global.align_v_center_icon}, {'text': 'Bottom', 'value': 5, 'icon': Global.align_v_bottom_icon}]


 ,
 : 'Canvas',
 : 'Project'},

: {
  : 'Default',
  : 'Type',
  : 'layer_select_tooltip',
  : {
   : [{'text': '2D', 'value': 0},
   'text': '3D', 'value': 1}]
  ,
  : 'Layer',
  : 'Project'
 ,
:
  'input_name': 'Msaa',
  : 'Anti-aliasing.',
  : 'Rendering',
  : 0,
  : {
   : 'msaa',
  ,
  : 'Layer',
  : 'Project'},
:
  'input_name': 'Auto',
  : '',
  : 'Buffer',
  : True,
  : 'Layer',
  : 'Project'},
:
  'input_name': 'Min',
  : '',
  : 'Buffer',
  : -10,
  : 'Layer',
  : 'Project',
  : {
   : -10,
   : 10,
   : True,
   : True,
   : 0,
   : 'm'
  },
:
  'input_name': 'Max',
  : '',
  : 'Buffer',
  : 10,
  : 'Layer',
  : 'Project',
  : {
   : -10,
   : 10,
   : True,
   : True,
   : 0,
   : 'm'
  },
:
  'input_name': 'Projection',
  : 'Camera3D',
  : 1,
  : {
   : [{'text': 'Orthogonal', 'value': 1}, {'text': 'Perspective', 'value': 0}]

  ,
  : 'Layer',
  : 'Project'
,
:
  'input_name': 'FOV',
  : 'camera_fov_tooltip',
  : 'Camera3D',
  : 50,
  : {
   : 1,
   : 179,
   : 0.1,
   : '°'
  ,
  : 'Layer',
  : 'Project'
 ,
:
 'input_name': 'Rotation',
 : 'Camera',
 : Vector3 (-30, 45, 0),
 : {
  : -360,
  : 360,
  : True,
  : True,
  : 0.01,
  : '°'
 ,
 : 'Layer',
 : 'Project'
,
:
  'input_name': 'Color',
  : 'environment_ambient_color_tooltip',
  : 'Ambient 2D',
  : Color ('#FFFFFF'),
  : {
   : True
  ,
  : 'Layer',
  : 'Project'},
:
  'input_name': 'Color',
  : 'environment_ambient_color_tooltip',
  : 'Ambient 3D',
  : Color ('#646464'),
  : {
   : True
  ,
  : 'Layer',
  : 'Project'},
 :
  'input_name': 'Intensity',
  : 'environment_ambient_intensity_tooltip',
  : 'Ambient 3D',
  : 1.0,
  : {
   : 0,
   : 10,
   : True,
   : 0.01
  ,
  : 'Layer',
  : 'Project'},

  :
  'input_name': 'Enable',
  : 'environment_light_tooltip',
  : 'Directional Light',
  : True,
  : 'Layer',
 : 'Project'},
 :
  'input_name': 'Color',
  : 'environment_light_color_tooltip',
  : 'Directional Light',
  : Color ('#FFFFFF'),
  : 'Layer',
 : 'Project'},
 :
  'input_name': 'Intensity',
  : 'environment_light_intensity_tooltip',
  : 'Directional Light',
  : 0.7,
  : {
   : 0,
   : 10,
   : True,
   : 0.01
  ,
  : 'Layer',
 : 'Project'},
 :
  'input_name': 'Rotation',
  : 'Directional Light',
  : Vector3 (-30, 20, 0),
  : {
   : -360,
   : 360,
   : True,
   : True,
   : 0.01,
   : '°'
  ,
  : 'Layer',
 : 'Project'},
 : {
  : 'Name',
  : 'anim_name_tooltip',
  : tr ('New animation'),
  : 'Animation',
  : 'Animation',
 : 'Project'
 ,
: {

  : 'Length',
  : 1.0,
  : {
   : 0.001,
   : 1,
   : True,
   : False,
   : 0,
   : 's'
  ,
  : 'Animation',
  : 'Animation',
 : 'Project'
 ,
 : {
  : 'Freq.',
  : 'anim_fps_tooltip',
  : 30,
  : {
   : 1,
   : 200,
   : 0,
   : 'FPS'
  ,
  : 'Animation',
  : 'Animation',
 : 'Project'
 ,
 : {

  : 'Loop',
  : True,
  : 'Animation',
  : 'Animation',
 : 'Project'
 ,
 : {

  : 'Display only selected',
  : False,
  : 'Animation',
  : 'Track',
  : 'button_filter_tooltip',
 : 'Project'
 ,
 : {

  : 'Unit',
  : 0,
  : {

   : [{'text': 'Frames', 'value': 0}, {'text': 'Seconds', 'value': 1}]

  ,
  : 'Animation',
  : 'Animation',
 : 'Project'
 ,
 : {

  : 'Auto add key',
  : True,
  : 'button_rec_tooltip',
  : 'Animation',
  : 'Key',
 : 'Project'
 ,
 : {

  : 'Replace Only',
  : False,
  : 'animation_auto_add_key_replace_only_tooltip',
  : 'Animation',
  : 'Key',
 : 'Project'
 ,
 : {

  : 'Non-empty tracks only',
  : True,
  : 'animation_auto_add_key_non_empty_track_only_tooltip',
  : 'Animation',
  : 'Key',
 : 'Project'
 ,
 : {

  : 'Add key on track creation',
  : False,
  : 'animation_auto_add_key_track_creation_tooltip',
  : 'Animation',
  : 'Key',
 : 'Project'
 ,
 : {
  : 'Snap',
  : True,
  : {
  ,
  : 'Animation',
  : 'Snap',
 : 'Project'
 ,
 : {
  : 'Mode',
  : 0,
  : {

   : [{'text': 'Adaptative', 'value': 0}, {'text': 'Manual', 'value': 1}]

  ,
  : 'Animation',
  : 'Snap',
 : 'Project'
 ,
 : {
  : 'Position Snap',
  : 'anim_step_tooltip',
  : 0.1,
  : {
   : 0.001,
   : 10,
   : 0,
   : False,
   : True,
   : 's',
   : False
  ,
  : 'Animation',
  : 'Snap',
 : 'Project'
 ,
 : {
  : 'Position Snap',
  : 'anim_step_tooltip',
  : 1,
  : {
   : 1,
   : 10,
   : 0,
   : 1,
   : False,
   : True,
   : 'Frames',
   : False
  ,
  : 'Animation',
  : 'Snap',
 : 'Project'
 ,
 : {
  : 'Value Snap',
  : 'anim_step_tooltip',
  : 0.1,
  : {
   : 0.001,
   : 10,
   : 0,
   : False,
   : True,
   : 's',
   : False
  ,
  : 'Animation',
  : 'Snap',
 : 'Project'
 ,
 : {
  : 'Auto create',
  : 'animation_track_auto_create_tooltip',
  : 2,
  : {
   : [{'text': 'Bone transform', 'value': 0}, {'text': 'Object transform', 'value': 1}, {'text': 'Object transform + deform', 'value': 2}, {'text': 'Any input', 'value': 3}],
  ,
  : 'Animation',
  : 'Track',
 : 'Project'
 ,
 : {
  : 'Wrap',
  : 'anim_track_wrap_tooltip',
  : True,
  : 'Animation',
  : 'Track',
 : 'Project'
 ,

 : {
  : '2D Position',
  : 'animation_track_default_step_tooltip',
  : 0.0,
  : {
   : False,
   : 0,
   : 10,
   : 0,
   : False,
   : True,
   : 'px'
  ,
  : 'Animation',
  : 'Default track step',
  : 'Project'
 ,
 : {
  : '2D Rotation',
  : 'animation_track_default_step_tooltip',
  : 0.0,
  : {
   : False,
   : 0,
   : 90,
   : 0,
   : False,
   : True,
   : '°'
  ,
  : 'Animation',
  : 'Default track step',
  : 'Project'
 ,
 : {
  : '2D Scale',
  : 'animation_track_default_step_tooltip',
  : 0.0,
  : {
   : False,
   : 0,
   : 100,
   : 0,
   : False,
   : True,
   : '%'
  ,
  : 'Animation',
  : 'Default track step',
  : 'Project'
 ,
 : {
  : '3D Position',
  : 'animation_track_default_step_tooltip',
  : 0.0,
  : {
   : False,
   : 0,
   : 10,
   : 0,
   : False,
   : True,
   : 'm'
  ,
  : 'Animation',
  : 'Default track step',
  : 'Project'
 ,
 : {
  : '3D Rotation',
  : 'animation_track_default_step_tooltip',
  : 0.0,
  : {
   : False,
   : 0,
   : 90,
   : 0,
   : False,
   : True,
   : '°'
  ,
  : 'Animation',
  : 'Default track step',
  : 'Project'
 ,
 : {
  : '3D Scale',
  : 'animation_track_default_step_tooltip',
  : 0.0,
  : {
   : False,
   : 0,
   : 100,
   : 0,
   : False,
   : True,
   : '%'
  ,
  : 'Animation',
  : 'Default track step',
  : 'Project'
 ,


 : {
  : '2D Rotation',
  : 'animation_track_default_modulo_tooltip',
  : 360,
  : {
   : False,
   : 0,
   : 100,
   : 0.001,
   : False,
   : True,
   : '°'
  ,
  : 'Animation',
  : 'Default track modulo',
  : 'Project'
 ,
 : {
  : '3D Rotation',
  : 'animation_track_default_modulo_tooltip',
  : 360,
  : {
   : False,
   : 0,
   : 100,
   : 0.001,
   : False,
   : True,
   : '°'
  ,
  : 'Animation',
  : 'Default track modulo',
  : 'Project'
 ,
 : {
  : 'Advanced selection',
  : 'animation_key_advanced_selection_tooltip',
  : True,
  : 'Animation',
  : 'Key',
  : 'Project'
 ,
 : {
  : 'Transition',
  : {
   : 'transition'
  ,
  : 'Animation',
  : 'Key',
  : 'Project'
 ,
 : {
  : 'Easing',
  : {
   : 'easing'
  ,
  : 'Animation',
  : 'Key',
  : 'Project'
 ,
 : {
  : 'Handle Mode',
  : {
   : [{'text': 'Absolute', 'value': 0}, {'text': 'Relative', 'value': 1}, {'text': 'Normalized', 'value': 2},],
  ,
  : 'Animation',
  : 'Key',
  : 'Project'
 ,
 : {
  : 'Handle In',
  : Vector2 (-1, 0),
  : {
   : -100,
   : 100,
   : 0,
   : True,
   : True,
   : '%'
  ,
  : 'Animation',
  : 'Key',
  : 'Project'
 ,
 : {
  : 'Handle Out',
  : Vector2 (1, 0),
  : {
   : -100,
   : 100,
   : 0,
   : True,
   : True,
   : '%'
  ,
  : 'Animation',
  : 'Key',
  : 'Project'
 ,


:
 'input_name': 'Auto Reload',
 : 'resource_auto_reload_tooltip',
 : 'Files',
 : True,
 : 'Resource',
 : 'Import'
 ,
:
 'input_name': 'Saving mode',
 : 'saving_mode_tooltip',
 : 'Files',
 : 1,
 : {
  : [{'text': 'Path only', 'value': 0}, {'text': 'Path and data', 'value': 1}]

 ,
 : 'Resource',
 : 'Import'
 ,

:
 'input_name': 'Max size',
 : 'image_max_size_tooltip',
 : 'Transform',
 : 4096,
 : 'Image',
 : 'Import',
 : {
  : 1,
  : 16384,
  : 'px'
 
 ,
 :
 'input_name': 'Fit Canvas',
 : 'image_fit_canvas_tooltip',
 : 'Transform',
 : False,
 : 'Image',
 : 'Import'
 ,

 :
 'input_name': 'Detect Pixel Art',
 : 'image_detect_pa_tooltip',
 : 'Pixel Art',
 : True,
 : 'Image',
 : 'Import'
 ,
 :
 'input_name': 'Max colors',
 : 'image_pa_max_colors_tooltip',
 : 'Pixel Art',
 : 32,
 : 'Image',
 : 'Import',
 : {
  : 1,
  : 256
 
 ,
 :
 'input_name': 'Max size',
 : 'image_pa_max_size_tooltip',
 : 'Pixel Art',
 : 512,
 : 'Image',
 : 'Import',
 : {
  : 1,
  : 16384,
  : 'px'
 
 ,
 :
 'input_name': 'Default Pixel Scaling',
 : 'image_pa_default_pixel_scaling_tooltip',
 : 'Pixel Art',
 : 3,
 : 'Image',
 : 'Import',
 : {
  : 'pixel_scaling'
 
 ,

:
 'input_name': "Don't ask",
 : 'settings_aimage_anim_ask_tooltip',
 : 'Animation',
 : False,
 : 'Animated Image',
 : 'Import'
 ,
:
 'input_name': 'Add',
 : 'settings_aimage_add_anim_tooltip',
 : 'Animation',
 : 3,
 : {
  : [{'text': 'Never', 'value': 0}, {'text': 'item_no_animation', 'value': 1}, {'text': 'item_animation', 'value': 2},


  'text': 'item_in_new_animation', 'value': 3},
  'text': 'item_in_current_animation', 'value': 4}]
 ,
 : 'Animated Image',
 : 'Import'},
:
 'input_name': 'Type',
 : 'aseprite_import_type_tooltip',
 : 'Importer',
 : 0,
 : {
  : [{'text': '2D', 'value': 0},
  'text': '3D', 'value': 1}]
 ,
 : 'Aseprite',
 : 'Import'},
:
 'input_name': 'Mode',
 : 'aseprite_import_mode_tooltip',
 : 'Importer',
 : 0,
 : {
  : [{'text': 'aseprite_mode_flatten', 'value': 0},
  'text': 'aseprite_mode_separated', 'value': 1}]
 ,
 : 'Aseprite',
 : 'Import'},
:
 'input_name': 'Update FPS',
 : 'update_fps_tooltip',
 : 'Animation',
 : 0,
 : {
  : [{'text': 'item_no_track_exist', 'value': 0}, {'text': 'Always', 'value': 1}]

 ,
 : 'Animated Image',
 : 'Import'},
:
 'input_name': 'Update length',
 : 'update_length_tooltip',
 : 'Animation',
 : 0,
 : {
  : [{'text': 'item_no_track_exist', 'value': 0}, {'text': 'Always', 'value': 1}]

 ,
 : 'Animated Image',
 : 'Import'},

:
 'input_name': 'FBX2glTF location',
 : 'scene3d_fbx2gltf_location_tooltip',
 : 'Importer',
 : '',
 : '3D Scene',
 : 'Import',
 : {
  : FileDialog.FILE_MODE_OPEN_FILE,
  : ['exe'] if Global.is_windows () else [],
  : ['--help'],
  : 'fbx2gltf',
  : 'error_file_not_found',
  : False,
  : 'Download FBX2glTF',
  : 'https://github.com/godotengine/FBX2glTF/releases/latest',
 
 ,
:
 'input_name': 'Blender location',
 : 'scene3d_blender_location_tooltip',
 : 'Importer',
 : '',
 : '3D Scene',
 : 'Import',
 : {
  : FileDialog.FILE_MODE_OPEN_FILE,
  : ['exe'] if Global.is_windows () else (['app'] if Global.is_macos () else []),
  : ['--version'],
  : 'blender',
  : 'error_file_not_found',
  : False,
  : Global.is_macos (),
  : 'Download Blender',
  : 'https://www.blender.org/download/',
 
 ,
:
 'input_name': 'Create animations',
 : 'settings_scene3d_create_anim_tooltip',
 : 'Animations',
 : True,
 : '3D Scene',
 : 'Import'
 ,
: {
 : 'Project',
 : 'Drawing',
 : 'Colors',
 : 'Main Color',
 : '',
 : Color.WHITE,
 : {
  : True
 ,
,
: {
 : 'Project',
 : 'Drawing',
 : 'Colors',
 : 'Secondary Color',
 : '',
 : Color.BLACK,
 : {
  : True
 ,
,
: {
 : 'Project',
 : 'Drawing',
 : 'Colors',
 : 'Secondary Tool',
 : '',
 : -1,
 : {
  : [{'text': 'Same tool', 'value': -1}, {'text': 'separator', 'value': None}, {'text': 'Selection tool', 'value': 0, 'icon': preload ('res://asset/icons/selection.png')}, {'text': 'Lasso tool', 'value': 1, 'icon': preload ('res://asset/icons/lasso.png')}, {'text': 'Magic wand tool', 'value': 2, 'icon': preload ('res://asset/icons/magic_wand.png')}, {'text': 'Crop tool', 'value': 3, 'icon': preload ('res://asset/icons/crop.png')}, {'text': 'Pencil tool', 'value': 4, 'icon': preload ('res://asset/icons/edit_pa.png')}, {'text': 'Eraser tool', 'value': 5, 'icon': preload ('res://asset/icons/eraser_pa.png')}, {'text': 'Color picker tool', 'value': 6, 'icon': preload ('res://asset/icons/color_picker_pa.png')}, {'text': 'Bucket tool', 'value': 7, 'icon': preload ('res://asset/icons/bucket_pa.png')},],










  : True
 ,
,
: {
 : 'Project',
 : 'Drawing',
 : 'Selection',
 : 'Mode',
 : '',
 : 0,
 : {
  : [{'text': 'Replace', 'value': 0, 'icon': preload ('res://asset/icons/selection_replace.png')},
  'text': 'Add', 'value': 1, 'icon': preload ('res://asset/icons/selection_add.png')},
  'text': 'Substract', 'value': 2, 'icon': preload ('res://asset/icons/selection_substract.png')},
  'text': 'Intersect', 'value': 3, 'icon': preload ('res://asset/icons/selection_intersect.png')}
  ,
  : True
 ,
,
: {
 : 'Project',
 : 'Drawing',
 : 'Selection',
 : 'Shape',
 : '',
 : 0,
 : {
  : [{'text': 'Square', 'value': 0, 'icon': preload ('res://asset/icons/rectangle.png')},
  'text': 'Circle', 'value': 1, 'icon': preload ('res://asset/icons/circle.png')}
  ,
  : True
 ,
,
: {
 : 'Project',
 : 'Drawing',
 : 'Selection',
 : 'Rotation',
 : 2,
 : 'bdd',
 : 'pixel_scale',
 : {
  : 999
  
,
: {
 : 'Project',
 : 'Drawing',
 : 'Magic wand tool',
 : 'Tolerancy',
 : '',
 : 0,
 : {
  : 0,
  : 255,
  : 1,
  : '',
  : True
 ,
,
: {
 : 'draw_selection_shape',
 : 'Pencil tool',
 : 1,
 : ''
,
: {
 : 'Project',
 : 'Drawing',
 : 'Pencil tool',
 : 'Size',
 : '',
 : 16,
 : {
  : 1,
  : 128,
  : 1,
  : 'px',
  : True
 ,
,
: {
 : 'Project',
 : 'Drawing',
 : 'Pencil tool',
 : 'Pixel perfect',
 : False,
 : ''
,
: {
 : 'draw_selection_shape',
 : 'Eraser tool',
 : 1,
 : ''
,
: {
 : 'Project',
 : 'Drawing',
 : 'Eraser tool',
 : 'Opacity',
 : '',
 : 100,
 : {
  : 0,
  : 100,
  : 0,
  : '%',
  : True
 ,
,
: {
 : 'draw_pencil_size',
 : 'Eraser tool',
 : ''
,
: {
 : 'Project',
 : 'Drawing',
 : 'Eraser tool',
 : 'Pixel perfect',
 : False,
 : ''
,
: {
 : 'Project',
 : 'Drawing',
 : 'Color picker tool',
 : 'Pick',
 : '',
 : 0,
 : {
  : [{'text': tr ('Color') + '+' + tr ('Alpha'), 'value': 0},
  'text': 'Color', 'value': 1},
  'text': 'Alpha', 'value': 2}
  ,
  : True
 ,
,
: {
 : 'Project',
 : 'Drawing',
 : 'Color picker tool',
 : '',
 : '',
 : 0,
 : {
  : [{'text': 'All (after effects)', 'value': 0},
  'text': 'Current image (before effects)', 'value': 1}
  ,
  : True
 ,
,
: {
 : 'draw_magic_wand_tolerancy',
 : 'Bucket tool',
 : ''
,

: {
 : 'Project',
 : 'Drawing',
 : 'Settings',
 : 'Force visibility',
 : True,
 : ''
,
: {
 : 'Project',
 : 'Mesh',
 : 'Auto weight',
 : 'Bones influence area',
 : '',
 : True,
,
: {
 : 'Project',
 : 'Mesh',
 : 'Auto weight',
 : 'Limited bones per point',
 : '',
 : False,
,
: {
 : 'Project',
 : 'Mesh',
 : 'Auto weight',
 : 'Max bones per point',
 : '',
 : 3,
 : {
  : 1,
  : 10,
  : True,
  : 1
 ,
,
: {
 : 'Project',
 : 'Bezier',
 : 'Handles',
 : 'Constraint',
 : 'bezier_handle_constraint_tooltip',
 : Bdd.INPUT_TYPE.select,
 : 2,
 : {
  : [
   'text': 'None', 'value': 0, 'icon': Global.bezier_handles_none_icon},
   'text': 'Smooth', 'value': 1, 'icon': Global.bezier_handles_smooth_icon},
   'text': 'Symmetric', 'value': 2, 'icon': Global.bezier_handles_symetric_icon},
  
 ,
,
: {
 : 'Project',
 : 'Mesh',
 : 'Smooth tool',
 : 'Enabled',
 : '',
 : False,
,
: {
 : 'Project',
 : 'Mesh',
 : 'Smooth tool',
 : 'Size',
 : '',
 : 16,
 : {
  : 1,
  : 128,
  : 1,
  : 'px',
  : True
 ,
,
: {
  : 'Transition',
  : {
   : 'base_transitions'
  ,
  : 'Mesh',
  : 'Smooth tool',
  : 'Project'
 ,
 : {
  : 'Easing',
  : {
   : 'easing'
  ,
  : 'Mesh',
  : 'Smooth tool',
  : 'Project'
 ,


 _init ():
 ['layout_panels'] ['default_value'] = PanelList.get_default_layout ()