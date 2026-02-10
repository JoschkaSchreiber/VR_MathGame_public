shader_type spatial;

uniform float mouth_open : hint_range(0.0, 1.0) = 0.0; // 0 = closed, 1 = open
uniform float open_strength : hint_range(0.0, 1.0) = 0.05;
uniform float mouth_length = 0.6;
const float b_adjust = 0.6;

void vertex() {
	float b = (PI * 0.5) / mouth_length * b_adjust;
    float curve_factor = cos(VERTEX.y * PI * b);
	//float curve_factor = exp(-(VERTEX.y * VERTEX.y));

    if (VERTEX.z >= 0.0) {
        VERTEX.z += curve_factor * mouth_open * open_strength;
    } else {
        VERTEX.z -= curve_factor * mouth_open * open_strength;
    }
}

void fragment() {
    ALBEDO = vec3(1.0);
}
