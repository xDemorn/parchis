shader_type spatial;
render_mode blend_add, unshaded, depth_draw_never;

uniform vec4 glow_color : source_color = vec4(1.0, 0.85, 0.2, 1.0);
uniform float rim_power : hint_range(0.5, 8.0) = 2.5;
uniform float intensity : hint_range(0.0, 3.0) = 1.0;

void fragment() {
    float fresnel = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), rim_power);
    ALBEDO = glow_color.rgb * (fresnel + 0.15) * intensity;
}