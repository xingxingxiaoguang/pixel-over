shader_type canvas_item;

uniform float attenuation : hint_range(0, 10.0, 0.1) = 2.0;
uniform vec4 light_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);

void fragment() {
    // UV centered at (0.5, 0.5) → distance from center in [0, 1]
    vec2 centered = UV - vec2(0.5);
    float dist = length(centered) * 2.0; // 0 at center, 1 at edge

    // Clamp to circle boundary
    if (dist >= 1.0) {
        COLOR = vec4(0.0);
    } else {
	    // Attenuation: higher value = sharper falloff
	    float intensity = pow(1.0 - dist, attenuation);

	    COLOR = vec4(light_color.rgb, light_color.a * intensity);
		
	}
}