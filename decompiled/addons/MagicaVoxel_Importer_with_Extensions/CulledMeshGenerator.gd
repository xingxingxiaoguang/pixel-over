const Faces = preload ('./Faces.gd');
 vox_to_godot = Basis (Vector3.RIGHT, Vector3.FORWARD, Vector3.UP);

 generate (vox, voxel_data, scale, snaptoground):
 generator = VoxelMeshGenerator.new (vox, voxel_data, scale, snaptoground);

 generator.generate_mesh ();

 MeshGenerator:
 surfaces = {};

 ensure_surface_exists (surface_index: int, color: Color, material: Material):
  (surfaces.has (surface_index)): return;

  st = SurfaceTool.new ();
  .begin (Mesh.PRIMITIVE_TRIANGLES);
  .set_color (color);
  .set_material (material);
  [surface_index] = st;

 add_vertex (surface_index: int, vertex: Vector3):
  st = surfaces [surface_index] as SurfaceTool;
  .add_vertex (vertex);

 combine_surfaces ():
  mesh = None;
  surface_index in surfaces:
   surface = surfaces [surface_index] as SurfaceTool;
   .index ();
   .generate_normals ();
   = surface.commit (mesh);

   new_surface_index = mesh.get_surface_count () - 1;
   name = str (surface_index);
   .surface_set_name (new_surface_index, name);
  mesh;

 VoxelMeshGenerator:
 vox;
 voxel_data = {};
 scale: float;
 snaptoground: bool;

 _init (vox, voxel_data, scale, snaptoground):
  .vox = vox;
  .voxel_data = voxel_data;
  .scale = scale;
  .snaptoground = snaptoground;

 get_material (voxel):
  surface_index = voxel_data [voxel];
  vox.materials [surface_index]

 face_is_visible (voxel, face):
  (not voxel_data.has (voxel + face)):
   True;
  local_material = get_material (voxel);
  adj_material = get_material (voxel + face);
  adj_material.is_glass () && ! local_material.is_glass ();

 generate_mesh ():


  mins: Vector3 = Vector3 (1000000, 1000000, 1000000)

  maxs: Vector3 = Vector3 (-1000000, -1000000, -1000000)


  v in voxel_data:
   .x = min (mins.x, v.x)
   .y = min (mins.y, v.y)
   .z = min (mins.z, v.z)
   .x = max (maxs.x, v.x)
   .y = max (maxs.y, v.y)
   .z = max (maxs.z, v.z)

  vox_to_godot = Basis (Vector3.RIGHT, Vector3.FORWARD, Vector3.UP);
  yoffset = Vector3 (0, 0, 0);
  snaptoground: yoffset = Vector3 (0, - mins.z * scale, 0);
  gen = MeshGenerator.new ();

  voxel in voxel_data:
   voxelSides = []
   face_is_visible (voxel, Vector3.UP): voxelSides += Faces.Top
   face_is_visible (voxel, Vector3.DOWN): voxelSides += Faces.Bottom
   face_is_visible (voxel, Vector3.LEFT): voxelSides += Faces.Left
   face_is_visible (voxel, Vector3.RIGHT): voxelSides += Faces.Right
   face_is_visible (voxel, Vector3.BACK): voxelSides += Faces.Front
   face_is_visible (voxel, Vector3.FORWARD): voxelSides += Faces.Back

   surface_index = voxel_data [voxel];
   color = vox.colors [surface_index];
   material = vox.materials [surface_index].get_material (color);
   .ensure_surface_exists (surface_index, color, material);

   t in voxelSides:
    .add_vertex (surface_index, yoffset + vox_to_godot * (t + voxel) * scale);

  gen.combine_surfaces ();