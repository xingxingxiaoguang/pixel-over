#if CURRENT_RENDERER == RENDERER_FORWARD_PLUS
uniform sampler2D[20] sub_layers_no_effects  : source_color, filter_nearest;
uniform sampler2D[20] sub_layers  : source_color, filter_nearest;
uniform sampler2D[20] sub_layers_normal  : source_color, filter_nearest;
uniform sampler2D[20] sub_layers_depth  : source_color, filter_nearest;
#endif

uniform int sub_layer_count = 0;
uniform sampler2D viewport_depth_buffer  : source_color, filter_nearest;

vec4 get_depth_ordered_color(sampler2D viewport_texture,vec2 uv, int view_mode) {
	vec4 color = texture(viewport_texture, uv);
	if (color.a>0.0){
		color.rgb/=color.a; //fix darker transparent
	}
	if (sub_layer_count == 0) {
		return color;
	}
#if CURRENT_RENDERER == RENDERER_FORWARD_PLUS
    // Get the viewport depth (scene depth)
    float scene_depth = texture(viewport_depth_buffer, uv).r;

    // Track layers' depth and colors
    float depth_values[21];
    vec4 colors[21];

    // Store viewport depth as the first layer
    depth_values[0] = scene_depth;
    colors[0] = color;

    // Fetch all sub-layer depths and colors
    for (int i = 0; i < sub_layer_count; i++) {
        depth_values[i + 1] = texture(sub_layers_depth[i], uv).r;
		switch (view_mode) {
			case 0:
		        colors[i + 1] = texture(sub_layers_no_effects[i], uv);
				break;
			case 2:
		        colors[i + 1] = texture(sub_layers_normal[i], uv);
				break;
			case 3:
		        colors[i + 1] = texture(sub_layers_depth[i], uv);
				break;
			default:
		        colors[i + 1] = texture(sub_layers[i], uv);
				break;

		}
		if (colors[i + 1].a>0.0){
			colors[i + 1].rgb/=colors[i + 1].a; //fix darker transparent
		}
    }

	for (int i = 0; i < sub_layer_count+1; i++) {
        for (int j = i + 1; j < sub_layer_count+1; j++) {
            if (depth_values[j] < depth_values[i]) { // Swap if depth is higher (whiter)
                float temp_depth = depth_values[i];
                vec4 temp_color = colors[i];
                depth_values[i] = depth_values[j];
                colors[i] = colors[j];
                depth_values[j] = temp_depth;
                colors[j] = temp_color;
            }
        }
    }

	vec4 final_color = colors[0]; // Start with background
    for (int i = 1; i < sub_layer_count+1; i++) {
        final_color.rgb = mix(final_color.rgb, colors[i].rgb, colors[i].a);
        final_color.a = mix(final_color.a, 1.0, colors[i].a);
    }


    return final_color;
#else
	return color;
#endif
}
