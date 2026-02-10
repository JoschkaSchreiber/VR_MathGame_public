shader_type spatial;

uniform sampler2D texture_albedo;
uniform float grid_size = 50.0; // spacing for main lines
uniform float texture_resolution = 1000.0;
uniform vec4 grid_color : source_color = vec4(0, 0, 0, 0.25); // main line color and opacity
uniform float secondary_opacity = 0.1; // opacity for secondary lines
uniform float line_thickness = 1.0; // thickness of lines in pixels

void fragment() {
    vec4 tex_color = texture(texture_albedo, UV);
    
    vec2 pixel_uv = UV * texture_resolution;

    // Calculate main grid lines distance to nearest line (like before)
    vec2 main_grid_pos = pixel_uv / grid_size;
    vec2 main_grid_dist = abs(fract(main_grid_pos - 0.5) - 0.5) / fwidth(main_grid_pos);
    float main_line = min(main_grid_dist.x, main_grid_dist.y);

    // Calculate secondary grid lines at half spacing
    float half_grid_size = grid_size * 0.5;
    vec2 secondary_grid_pos = pixel_uv / half_grid_size;
    vec2 secondary_grid_dist = abs(fract(secondary_grid_pos - 0.5) - 0.5) / fwidth(secondary_grid_pos);
    float secondary_line = min(secondary_grid_dist.x, secondary_grid_dist.y);

    // Determine if pixel is on a main line or a secondary line
    if (main_line < line_thickness) {
        // Main grid line with full grid_color opacity
        ALBEDO = mix(tex_color.rgb, grid_color.rgb, grid_color.a);
    } else if (secondary_line < line_thickness) {
        // Secondary grid line with lower opacity
        vec4 secondary_color = vec4(grid_color.rgb, secondary_opacity);
        ALBEDO = mix(tex_color.rgb, secondary_color.rgb, secondary_color.a);
    } else {
        ALBEDO = tex_color.rgb;
    }
    
    ALPHA = tex_color.a;
}
