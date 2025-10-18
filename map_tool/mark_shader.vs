//static object
precision highp int;
precision mediump float;

in vec3 position;

in vec3 vertex_color;
varying vec3 v_vert_color;

uniform mat4 mat_proj;
uniform mat4 mat_view;

void main(void)
{
	gl_Position = mat_proj * mat_view * vec4(position.xyz, 1.0);
	v_vert_color = vertex_color;
}
