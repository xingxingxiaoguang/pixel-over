var properties = None;
 material: StandardMaterial3D = None;

 type:
 :
  properties.get ('_type', 'diffuse');

 weight:
 :
  float (properties.get ('_weight', 0));

 specular:
 :
  float (properties.get ('spec'));

 roughness:
 :
  float (properties.get ('rough'));

 flux:
 :
  float (properties.get ('flux'));

 refraction:
 :
  float (properties.get ('ior'));

 _init (properties):
 .properties = properties;

 is_glass ():
 self.type == '_glass';

 get_material (color: Color):
 (material != None): return material;

 = StandardMaterial3D.new ();
 .vertex_color_is_srgb = True;
 .vertex_color_use_as_albedo = True;

 (self.type):
  :
   .metallic = self.weight;
   .metallic_specular = self.specular;
   .roughness = self.roughness;
  :
   .emission_enabled = True;
   .emission = Color (color.r, color.g, color.b, self.weight);
   .emission_energy = self.flux;
  :
   .flags_transparent = True;
   .albedo_color = Color (1, 1, 1, 1 - self.weight);
   .refraction_enabled = True;
   .refraction_scale = self.refraction * 0.01;
   .roughness = self.roughness;
  , _:
   .roughness = 1;
 material;