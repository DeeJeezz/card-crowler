shader_type canvas_item;

uniform float opacity : hint_range(0, 1, 0.01) = 1.0;
uniform vec4 outline_color : source_color = vec4(1.0, 0.75, 0.1, 1.0);
uniform int radius_px : hint_range(0, 4, 1) = 2;

// В vertex() COLOR ещё не умножен на текстуру.
// Сохраняем цвет узла, чтобы в конце применить его и к иконке, и к контуру.
varying vec4 node_color;

void vertex() {
	node_color = COLOR;
}

void fragment() {
	
	vec4 final_outline_color = vec4(outline_color.r, outline_color.g, outline_color.b, opacity);
	
	vec4 base = texture(TEXTURE, UV);
	float max_alpha = base.a;

	// Ищем максимальную непрозрачность в круге вокруг текущего пикселя.
	// Верхний предел 4 соответствует максимуму radius_px в инспекторе.
	for (int y = -4; y <= 4; y++) {
		for (int x = -4; x <= 4; x++) {
			int dist_sq = x * x + y * y;

			if (dist_sq == 0 || dist_sq > radius_px * radius_px) {
				continue;
			}

			// TEXTURE_PIXEL_SIZE — размер одного пикселя текстуры
			// в координатах UV. По X и Y он может отличаться.
			vec2 offset_uv = vec2(float(x), float(y)) * TEXTURE_PIXEL_SIZE;
			vec2 sample_uv = UV + offset_uv;

			// За пределами изображения считаем фон прозрачным.
			if (sample_uv.x < 0.0 || sample_uv.x > 1.0 ||
				sample_uv.y < 0.0 || sample_uv.y > 1.0) {
				continue;
			}

			max_alpha = max(max_alpha, texture(TEXTURE, sample_uv).a);
		}
	}

	// Добавляем только ту часть силуэта, которой не было в исходнике.
	// На полностью непрозрачном рисунке добавка будет нулевой.
	float added_alpha = (max_alpha - base.a) * final_outline_color.a;
	float final_alpha = base.a + added_alpha;

	// Смешиваем цвета с учётом их вклада в прозрачность.
	// Это сохраняет сглаженные края исходной иконки.
	vec3 weighted_rgb = base.rgb * base.a + final_outline_color.rgb * added_alpha;
	vec3 final_rgb = weighted_rgb / max(final_alpha, 0.00001);

	COLOR = vec4(final_rgb, final_alpha) * node_color;
}
