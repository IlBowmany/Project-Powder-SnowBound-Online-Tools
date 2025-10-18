//
precision mediump float;

in vec2 position;
in ivec4 i_color;
in vec2 tuv;

uniform vec2 screenSize;
uniform vec2 obj_pos;
uniform int enabled;
varying mediump vec4 v_color;
varying mediump vec2 texCoords;
varying mediump vec2 frag_pos;

void main()
{
	vec2 pos = vec2(position.x + obj_pos.x, position.y + obj_pos.y);
        gl_Position = vec4(pos.x * 2.0 / screenSize.x - 1.0, pos.y * -2.0 / screenSize.y + 1.0 ,0.0,1.0);
	frag_pos = pos;
	texCoords = tuv;
	vec4 c1 = vec4(i_color) / 255.0;
        if(enabled == 0)
	{
		float c = ((c1.r + c1.g + c1.b) / 3.0 - 0.5) / 2.0 + 0.5;
		c1 = vec4(c, c, c, c1.a);
	}
	v_color = c1;
}
