varying mat4 screen_matrix;
varying mat4 model_matrix;
varying mat4 canvas_matrix;
varying vec2 viewport_size;

float fmod(float x, float y) {
    return sign(x) * (abs(x) - y * floor(abs(x) / y));
}

float fposmod(float x, float y) {
    return ((x) - y * floor((x) / y));
}

bool is_acolor_equal(vec4 c1, vec4 c2) {
	return abs(c1.r-c2.r)<0.004 && abs(c1.b-c2.b)<0.004 && abs(c1.g-c2.g)<0.004 && abs(c1.a-c2.a)<0.004;
}

bool is_color_equal(vec3 c1, vec3 c2) {
	return abs(c1.r-c2.r)<0.004 && abs(c1.b-c2.b)<0.004 && abs(c1.g-c2.g)<0.004;
}

vec3 transform_position_3d(mat4 m, vec3 v)
{
	vec4 u = m * vec4(v, 1.0);
	return u.xyz / u.w;
}

vec2 uv_to_screen_uv(vec2 uv, vec2 texture_pixel_size) {
    // Convert UV to local position in pixels
    vec2 local_pos = uv / texture_pixel_size;

    // Local → World
    vec4 world_pos = model_matrix * vec4(local_pos, 0.0, 1.0);

    // World → Canvas
    vec4 canvas_pos = canvas_matrix * world_pos;

    // Canvas → Clip (screen)
    vec4 clip_pos = screen_matrix * canvas_pos;

    // Convert from clip space (-1 to 1) to screen_uv (0 to 1)
    vec2 screen_uv = (clip_pos.xy * 0.5) + 0.5;

    return screen_uv;
}

vec2 screen_uv_to_uv(vec2 screen_uv, vec2 texture_pixel_size) {
    // Convert from screen_uv (0 to 1) to clip space (-1 to 1)
    vec2 clip_xy = (screen_uv * 2.0) - 1.0;

    // Construct clip space position
    vec4 clip_pos = vec4(clip_xy, 0.0, 1.0);

    // Invert transform: Clip → Canvas → World → Local
    vec4 canvas_pos = inverse(screen_matrix) * clip_pos;
    vec4 world_pos = inverse(canvas_matrix) * canvas_pos;
    vec4 local_pos = inverse(model_matrix) * world_pos;

    // Convert to UV
    vec2 uv = local_pos.xy * texture_pixel_size;
    return uv;
}
