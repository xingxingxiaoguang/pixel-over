const Faces = preload ('./Faces.gd')
 VoxData = preload ('./VoxFormat/VoxData.gd')
 vox_to_godot = Basis (Vector3.RIGHT, Vector3.FORWARD, Vector3.UP)


 FaceOrientation {
 = 0,
 = 1,
 = 2,
 = 3,
 = 4,
 = 5,



 face_orientations: Array = [
 .Top,
 .Bottom,
 .Left,
 .Right,
 .Front,
 .Back



 depth_axis: Array = [
 .AXIS_Z,
 .AXIS_Z,
 .AXIS_X,
 .AXIS_X,
 .AXIS_Y,
 .AXIS_Y,



 width_axis: Array = [
 .AXIS_Y,
 .AXIS_Y,
 .AXIS_Z,
 .AXIS_Z,
 .AXIS_X,
 .AXIS_X,



 height_axis: Array = [
 .AXIS_X,
 .AXIS_X,
 .AXIS_Y,
 .AXIS_Y,
 .AXIS_Z,
 .AXIS_Z,




 face_checks: Array = [
 (0, 0, 1),
 (0, 0, -1),
 (-1, 0, 0),
 (1, 0, 0),
 (0, -1, 0),
 (0, 1, 0),



 face_meshes: Array = [
 .Front,
 .Back,
 .Left,
 .Right,
 .Bottom,
 .Top,



 normals: Array = [
 (0, 1, 0),
 (0, -1, 0),
 (-1, 0, 0),
 (1, 0, 0),
 (0, 0, 1),
 (0, 0, -1),



 st: SurfaceTool = SurfaceTool.new ()



 faces: Dictionary


 mins: Vector3 = Vector3 (1000000, 1000000, 1000000)


 maxs: Vector3 = Vector3 (-1000000, -1000000, -1000000)





 generate (vox: VoxData, voxel_data: Dictionary, scale: float, snaptoground: bool):


 .begin (Mesh.PRIMITIVE_TRIANGLES)


 voxel_data.size () == 0:
  st.commit ()


 v in voxel_data:
  [v] = vox.colors [voxel_data [v]]


 v in voxel_data:
  .x = min (mins.x, v.x)
  .y = min (mins.y, v.y)
  .z = min (mins.z, v.z)
  .x = max (maxs.x, v.x)
  .y = max (maxs.y, v.y)
  .z = max (maxs.z, v.z)


 o in face_orientations:
  (voxel_data, o, scale, snaptoground)


 material = StandardMaterial3D.new ()
 .vertex_color_is_srgb = True
 .vertex_color_use_as_albedo = True
 .roughness = 1
 .set_material (material)
 st.commit ()


 generate_geometry_for_orientation (voxel_data: Dictionary, o: int, scale: float, snaptoground: bool) -> void:

 da: int = depth_axis [o]
 slice in range (mins [da], maxs [da] + 1):
  faces: Dictionary = query_slice_faces (voxel_data, o, slice)
  faces.size () > 0:
   (faces, o, slice, scale, snaptoground)



 query_slice_faces (voxel_data: Dictionary, o: int, slice: float) -> Dictionary:
 ret: Dictionary = Dictionary ()
 da = depth_axis [o]
 v in voxel_data:
  v [da] == slice and voxel_data.has (v + face_checks [o]) == False:
   [v] = voxel_data [v]
 ret


 generate_geometry (faces: Dictionary, o: int, slice: float, scale: float, snaptoground: bool) -> void:
 da: int = depth_axis [o]
 wa: int = width_axis [o]
 ha: int = height_axis [o]
 v: Vector3 = Vector3 ()
 [da] = slice


 [ha] = mins [ha]
 v [ha] <= maxs [ha]:

  [wa] = mins [wa]
  v [wa] <= maxs [wa]:
   faces.has (v):
    (faces, v, o, scale, snaptoground)
   [wa] += 1.0
  [ha] += 1.0



 generate_geometry_for_face (faces: Dictionary, face: Vector3, o: int, scale: float, snaptoground: bool) -> Dictionary:
 da: int = depth_axis [o]
 wa: int = width_axis [o]
 ha: int = height_axis [o]


 width: int = width_query (faces, face, o)
 height: int = height_query (faces, face, o, width)
 grow: Vector3 = Vector3 (1, 1, 1)
 [wa] *= width
 [ha] *= height


 yoffset = Vector3 (0, 0, 0);
 snaptoground: yoffset = Vector3 (0, - mins.z * scale, 0);

 .set_color (faces [face])
 .set_normal (normals [o])
 vert in face_meshes [o]:
  .add_vertex (yoffset + vox_to_godot * ((vert * grow) + face) * scale)


 v: Vector3 = Vector3 ()
 [da] = face [da]
 iy in range (height):
  [ha] = face [ha] + float (iy)
  ix in range (width):
   [wa] = face [wa] + float (ix)
   .erase (v)

 faces



 width_query (faces: Dictionary, face: Vector3, o: int) -> int:
 wd: int = width_axis [o]
 v: Vector3 = face
 faces.has (v) and faces [v] == faces [face]:
  [wd] += 1.0
 int (v [wd] - face [wd])



 height_query (faces: Dictionary, face: Vector3, o: int, width: int) -> int:
 hd: int = height_axis [o]
 c: Color = faces [face]
 v: Vector3 = face
 [hd] += 1.0
 faces.has (v) and faces [v] == c and width_query (faces, v, o) >= width:
  [hd] += 1.0
 int (v [hd] - face [hd])