// thanks to https://andreashackel.de/tech-art/stripes-shader-1/ for the stripe tutorial
shader_type canvas_item;

uniform vec4 first_color : source_color = vec4(1.0);
uniform vec4 second_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform bool animated = true;
uniform float width : hint_range(0, 2) = 0.05;
uniform float frequency = 50.0;
uniform float stripe_direction : hint_range(0, 1) = 0.5;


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
		vec2 ratio = (ts.x > ts.y) ? vec2(ts.y / ts.x, 1) : vec2(1, ts.x / ts.y);
		vec2 uv = UV * ratio;
		if(animated){
				uv -= TIME / frequency;
			// Generate diagonal stripes
			float pos = mix(uv.x, uv.y, stripe_direction) * frequency;
			float value = floor(fract(pos) + 0.5);
			COLOR = mix(first_color, second_color, step(1.0, mod(value, 2.0)));
		}
	}else {
		// Erase the texture's pixels in order to only keep the outline visible
		COLOR.a = 0.0;
	}
}
