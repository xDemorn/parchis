shader_type spatial;

instance uniform vec4 pawn_color : source_color = vec4(1.0);

uniform float roughness : hint_range(0.0, 1.0) = 0.5;

void fragment() {
    ALBEDO = pawn_color.rgb;
    ROUGHNESS = roughness;
}