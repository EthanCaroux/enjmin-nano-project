shader_type spatial;
render_mode cull_front, unshaded;

uniform vec4 outline_color : source_color = vec4(1.0);
uniform float thickness = 0.01;

void vertex() {
    // swap NORMAL for COLOR.rgb * 2.0 - 1.0 if you baked smoothed normals there
    VERTEX += normalize(NORMAL) * thickness;
}

void fragment() {
    ALBEDO = outline_color.rgb;
}