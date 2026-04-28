shader_type canvas_item;

uniform vec3 color_to = vec3(0.05, 0.05, 0.05);

void fragment() {
    vec2 uv = UV;
    float t = clamp(uv.y, 0.0, 1.0);
    COLOR = mix(COLOR, vec4(vec3(COLOR.r,COLOR.g,COLOR.b)-(color_to), 1.0), t);
}