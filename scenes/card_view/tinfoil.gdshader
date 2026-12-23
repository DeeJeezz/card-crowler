shader_type canvas_item;
render_mode unshaded;

uniform float foil_strength : hint_range(0.0, 2.0) = 0.55;
uniform float shine_strength : hint_range(0.0, 3.0) = 1.25;
uniform float shine_width : hint_range(0.01, 1.0) = 0.16;
uniform float shine_speed : hint_range(-2.0, 2.0) = 0.28;

uniform float rainbow_scale : hint_range(0.0, 10.0) = 2.8;
uniform float rainbow_speed : hint_range(-2.0, 2.0) = 0.12;

uniform float noise_scale : hint_range(1.0, 100.0) = 18.0;
uniform float noise_strength : hint_range(0.0, 1.0) = 0.18;
uniform float noise_speed : hint_range(-2.0, 2.0) = 0.04;

uniform float edge_strength : hint_range(0.0, 2.0) = 0.35;
uniform float edge_width : hint_range(0.001, 0.5) = 0.08;

uniform vec3 shine_color : source_color = vec3(1.0, 0.96, 0.82);

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);

	f = f * f * (3.0 - 2.0 * f);

	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));

	return mix(
		mix(a, b, f.x),
		mix(c, d, f.x),
		f.y
	);
}

void fragment() {
	vec4 source = COLOR;

	vec2 uv = UV;

	// Процедурный шум, который слегка двигается
	vec2 noise_uv = uv * noise_scale
		+ vec2(TIME * noise_speed, TIME * noise_speed * 0.37);

	float n = noise(noise_uv);
	float grain = (n - 0.5) * noise_strength;

	// Радужный переливающийся цвет
	float rainbow_phase =
		dot(uv, vec2(0.75, 0.35)) * rainbow_scale
		+ TIME * rainbow_speed
		+ n * 0.35;

	vec3 rainbow = 0.5 + 0.5 * cos(
		6.2831853 * (
			rainbow_phase
			+ vec3(0.0, 0.33, 0.67)
		)
	);

	// Диагональная движущаяся полоса блика
	float diagonal = dot(uv, vec2(0.9, 0.55))
		- TIME * shine_speed;

	float wrapped = fract(diagonal);
	float shine = exp(
		-pow((wrapped - 0.5) / shine_width, 2.0)
	);

	// Дополнительная мягкая подсветка внутри блика
	shine *= 0.65 + n * 0.7;

	// Подсветка краёв прямоугольника
	float distance_to_edge = min(
		min(uv.x, 1.0 - uv.x),
		min(uv.y, 1.0 - uv.y)
	);

	float edge = 1.0 - smoothstep(
		0.0,
		edge_width,
		distance_to_edge
	);

	// Основная сила радужного эффекта.
	// Шум делает фольгу менее равномерной.
	float foil_amount = foil_strength * (0.7 + n * 0.45);

	vec3 result = source.rgb;

	// Перелив цвета сохраняет рисунок карты,
	// но слегка окрашивает его в радужные оттенки.
	vec3 foil_tint = mix(
		vec3(1.0),
		0.62 + rainbow * 0.72,
		foil_amount
	);

	result *= foil_tint;

	// Лёгкая металлическая зернистость
	result += grain * foil_amount;

	// Движущийся светлый блик
	result += shine
		* shine_color
		* shine_strength
		* (0.65 + foil_amount);

	// Слабая подсветка краёв карты
	result += edge * edge_strength * rainbow;

	COLOR = vec4(clamp(result, 0.0, 1.0), source.a);
}
