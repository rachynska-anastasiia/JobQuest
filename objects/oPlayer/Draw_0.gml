// Малюємо звичайний спрайт
draw_self();

// ДЕБАГ: коло радіусу взаємодії
draw_set_color(c_lime);
draw_set_alpha(0.3);
draw_circle(x, y, interact_radius, false);
draw_set_alpha(1);
