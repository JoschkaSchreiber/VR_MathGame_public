shader_type spatial;
render_mode blend_add, unshaded, depth_draw_never, cull_disabled, fog_disabled;

uniform vec4 hologram_color : source_color = vec4(0.0, 0.7, 1.0, 1.0);
uniform float scan_speed = 0.25; // Speed of scanlines
uniform float scan_density = 40.0; // How many lines per unit
uniform float flicker_strength = 0.2; // Amount of flickerig
uniform float fresnel_strength = 2.0; // Amount of edge glow
uniform float fresnel_power = 3.0;

void fragment() {
    // UV coordinates
    vec2 uv = FRAGCOORD.xy / VIEWPORT_SIZE;

    // Moving scanlines
    float scan = sin((UV.y + TIME * scan_speed) * scan_density) * 0.5 + 0.5;

    // Random flicker effect
    float flicker = fract(sin(dot(UV * 100.0, vec2(12.9898, 78.233))) * 43758.5453);
    flicker = mix(1.0, flicker, flicker_strength);

    // Fresnel effect (glow stronger at edges)
    float fresnel = pow(1.0 - dot(NORMAL, VIEW), fresnel_power) * fresnel_strength;

    // Combine all effects
    float intensity = scan * flicker + fresnel;

    vec3 color = hologram_color.rgb * intensity;
    ALBEDO = color;
    EMISSION = color;
    ALPHA = 1.0 * intensity;
}
