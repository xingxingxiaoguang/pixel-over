@@tool
 Control


 var update_viewport = False: set = _set_update_viewport
 var updating = False

 need_refresh = False
 refreshing = False

 _set_update_viewport (_v = None):
 viewport_base / icon.flip_h = ! $viewport_base / icon.flip_h
 viewport_base / icon.rotation_degrees = fmod ($viewport_base / icon.rotation_degrees + 10, 360)
 = True
 rect: Rect2
 _process (delta):
 = $'%icon'.global_transform * ($'%icon'.get_rect ())
 ()
 '%camera_2d'.position = rect.position
 viewport8.size = rect.size
 texture_rect4.position = rect.position
 ($viewport8)
 RenderingServer.frame_post_draw



 texture_rect4.texture = None
 texture_rect4.texture = $viewport8.get_texture ()
 updating:
  viewport_base / icon.rotation_degrees = fmod ($viewport_base / icon.rotation_degrees + delta * 500, 360)
  = True


 need_refresh:
  = True
  viewport_list = [$viewport_base, $viewport2, $viewport3, $viewport4, $viewport5, $viewport6, $viewport7]
  vp in viewport_list:
   (vp)
   RenderingServer.frame_post_draw
  viewport_container_final_result.texture = viewport_list [-1].get_texture ()
  = False
  = False
  ('ok')
 _update_vp (vp: SubViewport):
 .render_target_update_mode = SubViewport.UPDATE_ONCE

 _ready ():
 new = Sprite2D.new ()
 (new)
 (new.owner)
 ($'%icon'.owner)
 ($'%icon'.get_world_2d ())
 ($'%sprite'.get_world_2d ())
 tabs.add_tab ('test')
 tabs.set_tab_close_display_policy (TabBar.CLOSE_BUTTON_SHOW_ACTIVE_ONLY)
 tabs.add_tab ('test2')



 _on_button_pressed ():
 ()

 _draw ():
 (rect, Color.RED, False)
 ($texture_rect4.position, 4, Color.BLUE)