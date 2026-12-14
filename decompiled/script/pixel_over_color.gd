class_name PixelOverColor


 _sort_colors_hue (col1: Color, col2: Color):
 col1.h < col2.h

 _sort_colors_brightness (col1: Color, col2: Color):
 col1.v < col2.v

 _sort_colors_saturation (col1: Color, col2: Color):
 col1.s < col2.s

 _sort_colors_red (col1: Color, col2: Color):
 col1.r < col2.r

 _sort_colors_blue (col1: Color, col2: Color):
 col1.b < col2.b

 _sort_colors_green (col1: Color, col2: Color):
 col1.g < col2.g

 _sort_colors (a: Color, b: Color):
 sqrt (a.r * a.r + a.g * a.g + a.b * a.b) < sqrt (b.r * b.r + b.g * b.g + b.b * b.b)


 rgb_to_cielab (rgb_color: Color):

 r = rgb_color.r / 255
 g = rgb_color.g / 255
 b = rgb_color.b / 255


 x = 0.4124 * r + 0.3576 * g + 0.1805 * b
 y = 0.2126 * r + 0.7152 * g + 0.0722 * b
 z = 0.0193 * r + 0.1192 * g + 0.9505 * b


 x_n = 95.047
 y_n = 100.0
 z_n = 108.883
 = x / x_n
 = y / y_n
 = z / z_n
 x > 0.008856:
  = pow (x, (1 / 3))
 :
  = (7.787 * x) + (16 / 116)
 y > 0.008856:
  = pow (y, (1 / 3))
 :
  = (7.787 * y) + (16 / 116)
 z > 0.008856:
  = pow (z, (1 / 3))
 :
  = (7.787 * z) + (16 / 116)
 l = (116 * y) - 16
 a = 500 * (x - y)
 = 200 * (y - z)

 Vector3 (l, a, b)


 cielab_distance (a: Color, b: Color):
 (rgb_to_cielab (a) - rgb_to_cielab (b)).length ()


 sort_colors (colors: Array, space: = 'cielab') -> Array:
 colors.is_empty ():
  []
 .sort_custom (Callable (self, '_sort_colors_brightness'))

 visited: = []
 current_location: Color = colors [0]
 .push_back (current_location)
 longest_nearest_distance = 0
 longest_nearest_location: Color

 len (visited) < len (colors):

  nearest_location: Color
  nearest_distance: float = INF
  location in colors:
   location in visited:
    
   d = 0
   space:
    :
     = Vector3 (current_location.h, current_location.s, current_location.v).distance_squared_to (Vector3 (location.h, location.s, location.v))
    :
     = Vector3 (current_location.r, current_location.g, current_location.b).distance_squared_to (Vector3 (location.r, location.g, location.b))
    :
     = cielab_distance (current_location, location)
    :
     colors
   d < nearest_distance:
    = location
    = d
  nearest_distance > longest_nearest_distance:
   = nearest_distance
   = nearest_location

  .push_back (nearest_location)
  = nearest_location





 visited

 sort_palette_image (palette: Image, space: = ''):
 ! palette is Image:
  
 colors: Array = []
 k in palette.get_width ():
  .push_back (palette.get_pixel (k, 0))
 = sort_colors (colors, space)
 k in palette.get_width ():
  .set_pixel (k, 0, colors [k])