shader_type canvas_item;

#include "include/utils.gdshaderinc"

uniform sampler2D SCREEN_TEXTURE:hint_screen_texture;

uniform bool enable_grid = true;

uniform bool mode_2d = true;

uniform vec4 grid_color:source_color  = vec4(0.5);

uniform vec2 grid_size = vec2(16,16);

uniform float zoom = 1.0;

uniform bool enable_axes = true;

uniform vec4 x_axis_color:source_color = vec4(1.0);
uniform vec4 y_axis_color:source_color = vec4(1.0);
uniform vec4 z_axis_color:source_color = vec4(0.35,0.41,0.53,1.0);

uniform bool show_canvas = true;
uniform vec4 canvas_color:source_color = vec4(1.0,1.0,1.0,0.5);
uniform vec2 canvas_cont_pos = vec2(0,0);
uniform vec2 origin = vec2(10,10);
uniform vec2 canvas_pos = vec2(10,10);
uniform vec2 canvas_end = vec2(10,10);

uniform vec2 unprojected_origin = vec2(0.0);
uniform vec2 unprojected_x = vec2(0.0);
uniform vec2 unprojected_y = vec2(0.0);
uniform vec2 unprojected_z = vec2(0.0);

uniform float texture_size = 1.0;

// Camera result: the 2D grid and axes drawn through the view of the edited object's camera (origin is then
// the view's world origin on the canvas), turned by its rotation, world pixels scaled by its zoom
uniform bool use_view = false;
uniform float view_rotation = 0.0;
uniform float view_zoom = 1.0;

void fragment(){
	vec2 pixel_size = SCREEN_PIXEL_SIZE;
	ivec2 isize = textureSize(SCREEN_TEXTURE,0);
	vec2 size = vec2(isize)/texture_size;
	vec4 color = vec4(0.0);
	vec2 origin_fixed = origin*zoom+canvas_cont_pos;
	vec2 uv = SCREEN_UV/pixel_size/texture_size;
	//origin_fixed.y=float(size.y)-origin_fixed.y;
	vec2 pos = vec2(((uv.x)-origin_fixed.x),((uv.y)-origin_fixed.y));
	if (use_view){
		// the offset from the world origin along the world axes (screen pixels)
		float c = cos(view_rotation);
		float s = sin(view_rotation);
		pos = vec2(c*pos.x + s*pos.y, -s*pos.x + c*pos.y);
	}
	//grid
	if (enable_grid){
		if (mode_2d){
			vec2 grid_size_fixed = (grid_size*zoom);
			if (use_view){
				grid_size_fixed *= view_zoom;
			}
			float modx = fposmod(pos.x, (grid_size_fixed.x));
			float mody = fposmod(pos.y, (grid_size_fixed.y));
			if ( (modx < 1.0) || (mody < 1.0)){
				color = grid_color;
				if (mody>=1.0){
					if (grid_size_fixed.x<8.0){
						color.a=color.a*grid_size_fixed.x/8.0;
					}
				}else if (modx>=1.0){
					if (grid_size_fixed.y<8.0){
						color.a=color.a*grid_size_fixed.y/8.0;
					}
				}else{
					if (grid_size_fixed.x<8.0){
						color.a=color.a*grid_size_fixed.x/8.0;
					}
				}

			}
		}

	}

	if (enable_axes){
		if (mode_2d){
			if (use_view){
				// the world axes through the view, 1 screen pixel wide like the lines of the grid
				if (pos.x >= 0.0 && pos.x < 1.0){
					color = y_axis_color;
				}
				if (pos.y >= 0.0 && pos.y < 1.0){
					color = x_axis_color;
				}
			}else{
				if ((uv.x) >= origin_fixed.x && uv.x-1.0<origin_fixed.x){
					color = y_axis_color;
				}
				if ((uv.y) >= origin_fixed.y && uv.y-1.0<origin_fixed.y){
					color = x_axis_color;
				}
			}

		}else{
			vec2 o = unprojected_origin*zoom+canvas_cont_pos;
			//o.y=float(size.y)-o.y;
			vec2 x = unprojected_x*zoom+canvas_cont_pos;
			vec2 y = unprojected_y*zoom+canvas_cont_pos;
			vec2 z = unprojected_z*zoom+canvas_cont_pos;
			vec2 axes[] = {x,y,z};
			vec2 p = vec2(((uv.x)-o.x),((uv.y)-o.y));

			for (int k=0;k<3;k++){
				vec2 axe = axes[k];
				//axe.y=float(size.y)-axe.y;
				bool valid=true;
				float a = (axe.y-o.y)/(axe.x-o.x);
				float b = 1.0;
				if ((axe.x-o.x)==0.0){
					a=1.0;
					if ((axe.y-o.y)==0.0){
						valid = false;
					}
					b=0.0;
				}
				if (valid){
					if ((p.y*b)<(a*p.x)){
					for (int i=0;i<4;i++){
						float angle=PI/2.0*float(i);
						vec2 new_uv = uv + vec2(cos(angle),sin(angle));
						vec2 new_pos = vec2(((new_uv.x)-o.x),((new_uv.y)-o.y));
						if ((new_pos.y*b)>=(a*new_pos.x)){
							color =  k==0?x_axis_color:(k==1?y_axis_color:z_axis_color);
						}
					}
					}

				}
			}

		}
	}
	if (show_canvas){
		//canvas
		vec4 col = canvas_color;
		ivec2 icanvas_pos =ivec2(canvas_pos*zoom+canvas_cont_pos);
		ivec2 icanvas_end =ivec2(canvas_end*zoom+canvas_cont_pos);
		if (int(uv.x)+1 == icanvas_pos.x || int(uv.x) == icanvas_end.x){
			if (int(uv.y)+1 <= icanvas_pos.y){
				if (int(uv.y)+1 >= icanvas_end.y){
					color = col;
				}
			}
		}
		if (int(uv.y)+1 == icanvas_pos.y || int(uv.y)+1 == icanvas_end.y){
			if (int(uv.x)+1 >= icanvas_pos.x){
				if (int(uv.x)+1 <= icanvas_end.x){
					color = col;
				}
			}
		}
	}

	COLOR = color;
}