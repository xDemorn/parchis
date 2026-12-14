shader_type spatial;

const int N = 11;          // grid is 11x11, cells run from -5 to 5

uniform vec4 base_a : source_color = vec4(0.16, 0.17, 0.20, 1.0);
uniform vec4 base_b : source_color = vec4(0.19, 0.20, 0.24, 1.0);
uniform vec4 line_color : source_color = vec4(0.45, 0.47, 0.50, 1.0);
uniform float line_width : hint_range(0.0, 0.2) = 0.03;

uniform vec4 red : source_color = vec4(0.80, 0.20, 0.20, 1.0);
uniform vec4 blue : source_color = vec4(0.20, 0.20, 0.80, 1.0);
uniform vec4 green : source_color = vec4(0.20, 0.80, 0.20, 1.0);
uniform vec4 yellow : source_color = vec4(0.80, 0.80, 0.20, 1.0);

void fragment() {
    vec2 p = UV * float(N);
    ivec2 idx = clamp(ivec2(floor(p)), ivec2(0), ivec2(N - 1));   // 0..10
    ivec2 c = idx - ivec2(5);                                      // -5..5, like your labels
    vec2 f = fract(p);

    // dark checker
    vec3 col = ((idx.x + idx.y) % 2 == 0) ? base_a.rgb : base_b.rgb;

    // RED: home column, top-right yard, start square
    if ((c.x == 0 && c.y >= -4 && c.y <= -1)
        || (c.x >= 4 && c.y <= -4)
        || c == ivec2(1, -5)) {
        col = red.rgb;
    }
    // BLUE: home column, top-left yard, start square
    if ((c.y == 0 && c.x >= -4 && c.x <= -1)
        || (c.x <= -4 && c.y <= -4)
        || c == ivec2(-5, -1)) {
        col = blue.rgb;
    }
    // GREEN: home column, bottom-right yard, start square
    if ((c.y == 0 && c.x >= 1 && c.x <= 4)
        || (c.x >= 4 && c.y >= 4)
        || c == ivec2(5, 1)) {
        col = green.rgb;
    }
    // YELLOW: home column, bottom-left yard, start square
    if ((c.x == 0 && c.y >= 1 && c.y <= 4)
        || (c.x <= -4 && c.y >= 4)
        || c == ivec2(-1, 5)) {
        col = yellow.rgb;
    }

    // anti-aliased grid lines
    vec2 d = min(f, 1.0 - f);
    vec2 aa = fwidth(p);
    float edge = min(smoothstep(line_width, line_width + aa.x, d.x),
                     smoothstep(line_width, line_width + aa.y, d.y));
    col = mix(line_color.rgb, col, edge);

    ALBEDO = col;
    ROUGHNESS = 0.9;
}