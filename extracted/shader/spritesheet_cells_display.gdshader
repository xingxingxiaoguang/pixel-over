shader_type canvas_item;

uniform bool enable_grid = true;

uniform vec4 grid_color:source_color  = vec4(1.0,1.0,1.0,0.6);
uniform vec4 grid_color_secondary:source_color  = vec4(1.0,1.0,1.0,0.7);
uniform vec4 unselected_grid_color:source_color  = vec4(0,0,0,0.5);

uniform vec2 grid_number = vec2(4.0);
uniform vec2 grid_cell_size = vec2(1.0);
uniform vec2 grid_cell_padding = vec2(0.0);
uniform vec2 margin = vec2(0.0);

uniform bool inverted = false;

uniform vec2 grid_size = vec2(1,1);

uniform vec2 cells = vec2(0.0);
uniform int cell_number = 0;

float fmod(float x, float y) {
    return sign(x) * (abs(x) - y * floor(abs(x) / y));
}

void fragment(){
	ivec2 texture_size = textureSize(TEXTURE,0);
	vec4 color = texture(TEXTURE,UV);
	bool valid = false;
	vec4 curr_color = grid_color;
	if (enable_grid){
		vec2 curr_pixel=UV*(vec2(texture_size))-margin;
		vec2 grid_cell_total_size=grid_cell_size+grid_cell_padding;
//		vec2 cells=(vec2(texture_size)-margin)/grid_cell_total_size;
//		cells.x=floor(cells.x);
//		cells.y=floor(cells.y);
		vec2 curr_cells = (curr_pixel)/grid_cell_total_size;
		float curr_cell = cells.x*floor(curr_cells.y)+floor(curr_cells.x);
		if (cells.x<curr_cells.x || cells.y<curr_cells.y || curr_cells.x<0.0 || curr_cells.y<0.0){
			valid = !inverted;
		} else if (fmod(curr_pixel.x,grid_cell_total_size.x)>grid_cell_size.x){
			valid = !inverted;
		} else if (fmod(curr_pixel.y,grid_cell_total_size.y)>grid_cell_size.y){
			valid = !inverted;
		}else{
			valid = inverted;
			curr_color=int(curr_cell)%2==(int(cells.x)%2==0?int(curr_cells.y)%2:0)?grid_color:grid_color_secondary;
		}
		if (cell_number>0){
			if (curr_cell>=float(cell_number)){
				valid=true;
			}
//			int y=0;
//			for (int k=0;k<int(UV.y*grid_number.y);k++){
//				y+=int(grid_number.x);
//			}
//			if (cell_number<(int(UV.x*grid_number.x)+1)+y){
//				valid=false;
//			}
		}
		if (valid){
			color.rgb = mix(color.rgb,unselected_grid_color.rgb,unselected_grid_color.a);
		}else{
			color.rgb =  mix(color.rgb,curr_color.rgb,curr_color.a);
			if (color.a==0.0){
				color.rgb=curr_color.rgb;
			}
			color.a = clamp(color.a+curr_color.a,0.0,1.0);
		}
	}

	COLOR = color;
}