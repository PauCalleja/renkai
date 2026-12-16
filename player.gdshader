
shader_type canvas_item;

void fragment() {
    vec4 tex = texture(TEXTURE, UV);

    // Color del fondo de tu spritesheet
    vec3 fondo = vec3(0.502, 0.498, 1.0);

    // Eliminar el fondo
    if (distance(tex.rgb, fondo) < 0.025) {
        tex.a = 0.0;
    }

    COLOR = tex * COLOR;
}