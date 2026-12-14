class_name PixelOverShader

 resolve_shader_includes (
  : String,
  : String,
  : = {}
 -> String:
 result: = ''
 lines: = source_code.split ('\n')

 include_regex: = RegEx.new ()
 .compile ('^\\s*#include\\s+"(.+?)"')

 line in lines:
  match: = include_regex.search (line)
  match:
   include_path: = match.get_string (1)


   not include_path.is_absolute_path ():
    = base_path.path_join (include_path)

   = include_path.simplify_path ()


   already_included.has (include_path):
    

   [include_path] = True

   not FileAccess.file_exists (include_path):
    ('Shader include not found: %s' % include_path)
    

   include_code: = FileAccess.get_file_as_string (include_path)
   include_base: = include_path.get_base_dir ()


   = resolve_shader_includes (
    ,
    ,
    
   

   += '\n// BEGIN INCLUDE: %s\n' % include_path
   += include_code
   += '\n// END INCLUDE: %s\n' % include_path
  :
   += line + '\n'

 result

 load_shader_with_includes (path: String) -> String:
 not FileAccess.file_exists (path):
  ('Shader file not found: %s' % path)
  ''

 source: = FileAccess.get_file_as_string (path)
 resolve_shader_includes (source, path.get_base_dir ())