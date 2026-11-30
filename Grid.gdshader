shader_type spatial;

render_mode unshaded, depth_draw_always, cull_disabled;

uniform vec4 grid_color : source_color = vec4(0.0, 0.3, 0.8, 1.0);
uniform vec4 background_color : source_color = vec4(0.02, 0.0, 0.05, 1.0);

uniform float line_thickness = 0.05;
uniform float grid_spacing = 2.5;
uniform float glow_strength = 0.05;

uniform float blend_sharpness = 4.0;

varying vec3 world_pos;
varying vec3 world_normal;

void vertex() {
    world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;

    world_normal = normalize(
        MODEL_NORMAL_MATRIX * NORMAL
    );
}

float filtered_grid(vec2 coord, float spacing, float thickness) {
    vec2 coord_mod = mod(coord, spacing);
    vec2 dist = min(coord_mod, spacing - coord_mod);

    vec2 scale = fwidth(coord);

    vec2 lines = smoothstep(
        vec2(thickness) + scale,
        vec2(thickness) - scale,
        dist
    );

    return max(lines.x, lines.y);
}

void fragment() {
    vec3 normal = normalize(world_normal);

    // Triplanar blend weights
    vec3 blend = pow(abs(normal), vec3(blend_sharpness));
    blend /= max(blend.x + blend.y + blend.z, 0.0001);

    // Project grid onto each world-space axis
    float grid_x = filtered_grid(
        world_pos.zy,
        grid_spacing,
        line_thickness
    );

    float grid_y = filtered_grid(
        world_pos.xz,
        grid_spacing,
        line_thickness
    );

    float grid_z = filtered_grid(
        world_pos.xy,
        grid_spacing,
        line_thickness
    );

    // Blend the three projections
    float line_intensity =
        grid_x * blend.x +
        grid_y * blend.y +
        grid_z * blend.z;

    float glow = pow(
        clamp(line_intensity, 0.0, 1.0),
        glow_strength
    );

    ALBEDO = mix(
        background_color.rgb,
        grid_color.rgb,
        glow
    );

    ALPHA = 1.0;
}