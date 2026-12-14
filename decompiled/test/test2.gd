@@tool
 Node

 undo_redo: = POUndoRedo.new ()
 var update_normalmap: = False: set = set_update_normalmap

 var update_line2d: = False: set = set_update_line2d

 set_update_normalmap (value):
 tex = ImageTexture.new ()
 mat = $icon3.get_material ().duplicate ()
 .set_shader_parameter ('mode_depth', True)
 new_img: Image = await Global.po_image.generate_image_with_shader ($icon3.texture.get_image (), mat)

 .create_from_image (new_img)
 (new_img)
 icon4.texture = tex

 _input (event):
 event is InputEventMouseButton:
  event.button_index == 1:
   ('mouse left ' + ('pressed' if event.pressed else 'released'))
  event.button_index == 2:
   ('mouse right ' + ('pressed' if event.pressed else 'released'))

 test_curve ():
 curve / line_2d.clear_points ()
 curve = Curve.new ()
 .add_point (Vector2 (0, 0), 0.5, 0.5)
 .set_point_left_mode (0, Curve.TANGENT_LINEAR)
 .set_point_right_mode (0, Curve.TANGENT_LINEAR)

 .add_point (Vector2 (1, 1), 0.5, 0.5)
 .set_point_left_mode (1, Curve.TANGENT_LINEAR)
 .set_point_right_mode (1, Curve.TANGENT_LINEAR)
 .bake ()
 k in 100:
  v = float (k) / 100
  curve / line_2d.add_point (Vector2 (v, curve.sample (v)) * 64)

 points_inter: = PointsInterpolator.new ()
 .add_point (0, 0, Tween.TRANS_ELASTIC, Tween.EASE_IN)
 .add_point (1, 1, Tween.TRANS_SPRING, Tween.EASE_IN)
 .add_point (2, 0.5, Tween.TRANS_LINEAR, Tween.EASE_IN)
 .add_point (3, 0, Tween.TRANS_BOUNCE, Tween.EASE_IN)
 .add_point (4, 2, Tween.TRANS_BOUNCE, Tween.EASE_IN)
 .add_point (5, 0, Tween.TRANS_BOUNCE, Tween.EASE_IN)
 curve / line_2d.clear_points ()
 k in 100 * points_inter.points.size ():
  v = float (k) / 100

  curve / line_2d.add_point (Vector2 (v, points_inter.sample (v)) * 64)
 ('ok')
 test_matrix_mul ():
 ('###')
 ('TEST MATRIX MUL')
 t = Transform2D (Vector2 (1, 0), Vector2 (0, 1), Vector2 (12, 12))
 t2 = Transform3D (t)
 v = Vector2.ZERO
 v2 = Vector2 (0, 15)
 v3 = Vector3 (0, 0, 1)
 ('init')
 (t, '   ', t2)
 (v, '  ', v2)
 ('res')
 (t2 * v3)
 ('END TEST MATRIX MUL')
 ('###')



 undo (v):
 (v)

 test_image ():
 ('test img')
 img: = Image.create_empty (2, 2, False, Image.FORMAT_RGBA8)
 .fill (Color.WHITE)

 i in img.get_width ():
  j in img.get_height ():
   (img.get_pixel (i, j))

 .load_png_from_buffer ([137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 2, 0, 0, 0, 2, 8, 2, 0, 0, 0, 253, 212, 154, 115, 0, 0, 0, 1, 115, 82, 71, 66, 0, 174, 206, 28, 233, 0, 0, 0, 18, 73, 68, 65, 84, 8, 153, 99, 248, 255, 255, 63, 3, 4, 252, 255, 255, 31, 0, 41, 228, 5, 251, 103, 108, 255, 106, 0, 0, 0, 0, 73, 69, 78, 68, 174, 66, 96, 130])
 (Array (img.get_data ()))


 .load ('C:\\Users\\vince\\Documents\\projects\\assets\\cube_depth.png')
 .bump_map_to_normal_map (100.0)
 texture_rect2.texture.create_from_image (img)
 test_configfile ():
 ('test config')
 cf: = ConfigFile.new ()
 .set_value ('section', 'test', 1)
 .set_value ('section', 'testnull', None)
 (Global.get_pretty_print_configfile (cf))

 test_class ():
 ('test class')
 class_list = (ClassDB.get_class_list ())
 res: = []
 k in class_list:
  'PixelOver' in k:
   .push_back (k)
 (res)
 (ClassDB.class_exists ('InputData'))
 test = InputData.new ()
 (test.is_class ('InputData'))
 (test.get_script ().instance_has (InputData.new ()))
 (ProjectSettings.get_setting ('_global_script_classes'))

 _ready ():
 ('go')
 ({'a': [[1]]}.recursive_equal ({'a': [[1]]}, 1))
 
 ()
 (str (Rect2 (Vector2.LEFT, Vector2.ONE * 2)))
 
 anim = Animation.new ()
 .add_track (Animation.TYPE_VALUE)
 .track_insert_key (0, 0, Resource.new ())
 .track_insert_key (0, 0.5, [1, 2])
 (anim.value_track_interpolate (0, 0))
 (anim.value_track_interpolate (0, 0.6))
 





 res = (Global.list_files_in_directory ('C:\\Users\\vince\\Documents\\projects\\assets\\'))
 k in res:
  k.get_extension () == '':
   (k)
 (Time.get_datetime_string_from_system ())
 ('aa'.split (','))



 (1.0 / 11)
 (Global.compare_version ('0.0.0.1', '0.0.0.2'))
 ($sprite_transform_shader.transform)
 tmp = $sprite_transform_shader.global_transform.affine_inverse () * $sprite.global_transform
 sprite_transform_shader.material.set_shader_parameter ('transform_x', tmp.x)
 sprite_transform_shader.material.set_shader_parameter ('transform_y', tmp.y)



 ()












































 path: = 'C:\\Users\\vince\\Documents\\projects\\proto-edonizia-battle\\src\\dracaufeu.glb'


















 _on_http_request_request_completed (result, response_code, headers, body):
 text = (body.get_string_from_ascii ())
 = text.split ('iframe') [2]
 = 'https:' + text.split ('src=&quot;') [1].split ('&quot') [0]
 (text)


 _on_button_pressed ():
 text = ImageTexture.new ()

 texture_rect.texture = text


 _on_button2_pressed ():
 .undo ()



 _on_native_file_dialog_file_selected (path):
 (path)
 path == '':
  ('aaaaa')


 _on_native_file_dialog_files_selected (paths):
 (paths)


 _on_button3_pressed ():
 

 set_update_line2d (_v):
 path2d: Path2D = $'%path_2d'
 line2d: Line2D = path2d.get_node ('line2d')
 sprite: = path2d.get_node ('sprite')
 .clear_points ()
 points: = path2d.curve.get_baked_points ()
 idx in points.size ():
  point = points [idx]
  .add_point (point)
  idx == points.size () - 1:
   .position = point
   .rotation = Vector2.DOWN.angle_to (point - points [idx - 1])