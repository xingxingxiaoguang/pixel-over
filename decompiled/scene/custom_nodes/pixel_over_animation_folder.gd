class_name PixelOverAnimationFolder extends PixelOverNodeManager

 get_project_cont () -> Node:
 main = get_project_node ()
 ! main:
  None
 main.animation_manager_cont

 func is_animation () -> bool:
 True

 can_be_brother (po_node_brother: PixelOverNodeManager) -> bool:
 super (po_node_brother) and po_node_brother.get_parent () is PixelOverNodeManager

 can_be_parent (new_parent: PixelOverNodeManager) -> bool:
 ! super (new_parent):
  False
 new_parent is PixelOverAnimationFolder:
  True
 False

 get_all_animations (with_folders: = False) -> Array:
 res: = []
 sub_node in get_po_children_recursive ():
  sub_node.is_deleted ():
   
  sub_node is PixelOverAnimation or with_folders:
   .push_back (sub_node)
 res



 _init ():
 ()
 .hud_input_type = InputData.HudInputType.WITH_MENU

 _before_ready ():
 = tr ('Animation Folder')
 = Global.animation_folder_icon
 = 'animationfolder'
 = True
 = False

 _ready ():
 ._ready ()
 .visible = False
 ('pixel_over_animation_folder')

 _create_po_node () -> Node:
 None

 create_transform_tool (main_node: Node, selected: = False) -> TransformTool:
 None

 _can_add_shader () -> bool:
 False