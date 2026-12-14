// thanks to https://andreashackel.de/tech-art/stripes-shader-1/ for the stripe tutorial
shader_type canvas_item;

uniform vec4 line_color : source_color = vec4(1.0);
uniform float width : hint_range(0, 2) = 0.05;


bool inline(inout vec4 color,vec2 size,sampler2D text,vec2 uv){
	vec2 text_size = vec2(textureSize(text, 0));
	bool modified =false;
	if (color.a!=0.0){
		bool ok = false;
		for (int i=0;i<8;i++){
			float angle=PI/4.0*float(i);
			float outline = 1.0;
			vec2 new_uv = uv + vec2(round(cos(angle)),round(sin(angle))) * outline * size * width;
			vec4 side_color = texture(text,new_uv);
			if (side_color.a<=0.0){
				ok = true;
			}
		}

		//apply
		if (ok){
			modified = true;
		}
	}
	return modified;
}

void fragment() {
	COLOR = texture(TEXTURE, UV);
	vec2 ts = TEXTURE_PIXEL_SIZE;

	if (COLOR.a > 0.0 && inline(COLOR, ts, TEXTURE, UV)) {
		COLOR = line_color;
	}else {
		// Erase the texture's pixels in order to only keep the outline visible
		COLOR.a = 0.0;
	}
}
