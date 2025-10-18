//static object
precision highp int;
precision mediump float;

in vec3 position;

#ifdef TEX0
in vec2 uv0;
varying vec2 v_uv0;
uniform vec3 t0_center_rotate;
uniform vec4 t0_scale_translate;
#endif
#ifdef TEX1
in vec2 uv1;
varying vec2 v_uv1;
uniform vec3 t1_center_rotate;
uniform vec4 t1_scale_translate;
#endif
#ifdef TEX2
in vec2 uv2;
varying vec2 v_uv2;
uniform vec3 t2_center_rotate;
uniform vec4 t2_scale_translate;
#endif  
#ifdef TEX3
in vec2 uv3;
varying vec2 v_uv3;
uniform vec3 t3_center_rotate;
uniform vec4 t3_scale_translate;
#endif

#ifdef HAS_NORMAL
in vec3 normal;
varying vec3 v_norm;
#endif

#ifdef HAS_BONES
in vec4 weight;
in ivec4 bone_indices;
uniform mat4 bones[MAX_BONES];
#endif


uniform mat4 mat_proj;
uniform mat4 mat_view;
uniform mat3 mat_norm;

varying vec3 v_vert_pos;
varying vec2 v_distance;

void main(void)
{
	vec4 pos = vec4(position.xyz, 1.0);

#ifdef HAS_BONES
	pos = vec4((bones[bone_indices[0]] * pos * weight[0] + bones[bone_indices[1]] * pos * weight[1] + bones[bone_indices[2]] * pos * weight[2] + bones[bone_indices[3]] * pos * weight[3]).xyz, 1.0);
#endif


	gl_Position = mat_proj * mat_view * pos;

	float d = gl_Position.z / abs(gl_Position.w);
	float f_alpha = clamp((1.0 - (d - 0.9999) * 10000.0), 0.0, 1.0);
	float f_fog = exp2(clamp((1.0 - (d - 0.9999) * 10000.0), 0.0, 1.0)) - 1.0;

	v_distance = vec2(f_fog, f_alpha);

	v_vert_pos = vec3(pos) / pos.w;

#ifdef TEX0
	v_uv0 = (mat2(cos(t0_center_rotate.z), sin(t0_center_rotate.z), -sin(t0_center_rotate.z), cos(t0_center_rotate.z)) * (uv0 + t0_center_rotate.xy)) * t0_scale_translate.xy + t0_scale_translate.zw - t0_center_rotate.xy;
#endif
#ifdef TEX1
	v_uv1 = (mat2(cos(t1_center_rotate.z), sin(t1_center_rotate.z), -sin(t1_center_rotate.z), cos(t1_center_rotate.z)) * (uv1 + t1_center_rotate.xy)) * t1_scale_translate.xy + t1_scale_translate.zw - t1_center_rotate.xy;
#endif
#ifdef TEX2
	v_uv2 = (mat2(cos(t2_center_rotate.z), sin(t2_center_rotate.z), -sin(t2_center_rotate.z), cos(t2_center_rotate.z)) * (uv2 + t2_center_rotate.xy)) * t2_scale_translate.xy + t2_scale_translate.zw - t2_center_rotate.xy;
#endif
#ifdef TEX3
	v_uv3 = (mat2(cos(t3_center_rotate.z), sin(t3_center_rotate.z), -sin(t3_center_rotate.z), cos(t3_center_rotate.z)) * (uv3 + t3_center_rotate.xy)) * t3_scale_translate.xy + t3_scale_translate.zw - t3_center_rotate.xy;
#endif

#ifdef HAS_NORMAL
	vec3 norm = normal;

#ifdef HAS_BONES
	//TODO
	norm = (mat3(bones[bone_indices[0]]) * norm * weight[0] + mat3(bones[bone_indices[1]]) * norm * weight[1] + mat3(bones[bone_indices[2]]) * norm * weight[2] + mat3(bones[bone_indices[3]]) * norm * weight[3]);
#else
	norm = mat_norm * norm;
#endif
	v_norm = normalize(norm);
#endif
}
