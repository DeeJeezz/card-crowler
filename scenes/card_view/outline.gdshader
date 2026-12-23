shader_type canvas_item;

group_uniforms Tilt;
uniform vec2 tilt = vec2(0.0);
uniform vec2 rect_size = vec2(100.0, 150.0);
uniform float perspective : hint_range(0.5, 5.0) = 1.5;

group_uniforms Glare;
uniform vec2 glare_pos = vec2(0.0);
uniform float glare_amount : hint_range(0.0, 1.0) = 0.0;
uniform float glare_radius : hint_range(0.01, 2.0) = 0.45;
uniform vec4 glare_color : source_color = vec4(1.0);

group_uniforms Outline;
uniform float opacity : hint_range(0.0, 1.0, 0.01) = 1.0;
uniform vec4 outline_color : source_color = vec4(1.0, 0.75, 0.1, 1.0);
uniform int radius_px : hint_range(0, 4, 1) = 2;

group_uniforms;

varying vec3 perspective_uv;
varying vec2 projected_pos;
varying vec4 node_color;


// Получение цвета текстуры с учётом её границ
vec4 sample_card(sampler2D tex, vec2 uv) {
	if (
		uv.x < 0.0 || uv.x > 1.0 ||
		uv.y < 0.0 || uv.y > 1.0
	) {
		return vec4(0.0);
	}

	return texture(tex, uv);
}


void vertex() {
	node_color = COLOR;

	// Расширяем геометрию для внешнего контура
	vec2 padding = TEXTURE_PIXEL_SIZE * float(radius_px);

	vec2 expanded_uv = UV * (vec2(1.0) + padding * 2.0)
		- padding;

	vec2 original_local = (UV - vec2(0.5)) * rect_size;
	vec2 local = (expanded_uv - vec2(0.5)) * rect_size;

	vec3 p = vec3(local, 0.0);

	float cx = cos(tilt.x);
	float sx = sin(tilt.x);
	float cy = cos(tilt.y);
	float sy = sin(tilt.y);

	// Наклон по оси X
	p = vec3(
		p.x,
		p.y * cx,
		p.y * sx
	);

	// Наклон по оси Y
	p = vec3(
		p.x * cy + p.z * sy,
		p.y,
		-p.x * sy + p.z * cy
	);

	// Перспективная проекция
	float camera_distance = max(rect_size.x, rect_size.y)
		* perspective;

	float factor = camera_distance /
		max(camera_distance + p.z, 0.0001);

	VERTEX += p.xy * factor - original_local;

	perspective_uv = vec3(expanded_uv * factor, factor);

	// Позиция после наклона для корректного движения блика
	projected_pos = p.xy * factor + rect_size * 0.5;
}


void fragment() {
	// Восстанавливаем UV с учётом перспективы
	vec2 uv = perspective_uv.xy / perspective_uv.z;

	vec4 base = sample_card(TEXTURE, uv);

	// ========================================
	// GLARE — блик
	// ========================================

	float radius = max(rect_size.x, rect_size.y) * glare_radius;

	float dist = distance(projected_pos, glare_pos);

	float glow = 1.0 - smoothstep(
		0.0,
		max(radius, 0.0001),
		dist
	);

	base.rgb = mix(
		base.rgb,
		glare_color.rgb,
		glow * glare_amount * glare_color.a
	);

	// ========================================
	// OUTLINE — контур
	// ========================================

	float max_alpha = base.a;

	if (opacity > 0.0 && radius_px > 0 && base.a < 1.0) {

		for (int y = -4; y <= 4; y++) {
			for (int x = -4; x <= 4; x++) {

				int dist_sq = x * x + y * y;

				if (
					dist_sq == 0 ||
					dist_sq > radius_px * radius_px
				) {
					continue;
				}

				vec2 offset_uv = vec2(float(x), float(y))
					* TEXTURE_PIXEL_SIZE;

				vec2 sample_uv = uv + offset_uv;

				float sample_alpha = sample_card(
					TEXTURE,
					sample_uv
				).a;

				max_alpha = max(max_alpha, sample_alpha);
			}
		}
	}

	// Прозрачность добавленного контура
	float added_alpha = (max_alpha - base.a)
		* opacity * outline_color.a;

	float final_alpha = base.a + added_alpha;

	// Смешивание цветов с сохранением сглаживания
	vec3 weighted_rgb =
		base.rgb * base.a +
		outline_color.rgb * added_alpha;

	vec3 final_rgb = weighted_rgb /
		max(final_alpha, 0.00001);

	COLOR = vec4(final_rgb, final_alpha) * node_color;
}
