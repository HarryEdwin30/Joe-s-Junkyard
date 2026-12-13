var mguix = device_mouse_x_to_gui(0);
var mguiy = device_mouse_y_to_gui(0);

var squad_x = 550;
var squad_y = 400;

var x1 = squad_x;
var y1 = squad_y;
var x2 = x1 + 90;
var y2 = y1 + 80;

draw_set_colour(c_black);
draw_rectangle(x1, y1, x2, y2, false);
draw_set_colour(c_red);
draw_rectangle(x1, y1, x2, y2, true);

var title_x = x1 + 5;
var title_y = y1 + 1;
var title_str = "Squad Orders";
draw_set_font(backpackfont2);
draw_text(title_x, title_y, title_str);

var b0x1 = x1 + 12;
var b0y1 = title_y + 26;
var b0x2 = b0x1 + 65;
var b0y2 = b0y1 + 20;

var b0hover = false;

if (squad.attack == squad_attacks.fire_at_will) {
	b0hover = true;
}

if (b0hover) {
	draw_set_colour(c_red);
} else {
	draw_set_colour(c_black);
}
draw_rectangle(b0x1, b0y1, b0x2, b0y2, false);
draw_set_colour(c_red);
draw_rectangle(b0x1, b0y1, b0x2, b0y2, true);

var faw_x = b0x1 + 2;
var faw_y = b0y1;
var faw_str = "Fire At Will";
if (b0hover) {
	draw_set_colour(c_black);
}
draw_set_font(smallfontfornames);
draw_text(faw_x, faw_y, faw_str);

var b1x1 = x1 + 12;
var b1y1 = b0y1 + 24;
var b1x2 = b1x1 + 65;
var b1y2 = b1y1 + 20;

var b1hover = false;

if (squad.attack == squad_attacks.melee_only) {
	b1hover = true;
}

if (b1hover) {
	draw_set_colour(c_red);
} else {
	draw_set_colour(c_black);
}
draw_rectangle(b1x1, b1y1, b1x2, b1y2, false);
draw_set_colour(c_red);
draw_rectangle(b1x1, b1y1, b1x2, b1y2, true);

var mo_x = b1x1 + 1;
var mo_y = b1y1;
var mo_str = "Prefer Melee";
if (b1hover) {
	draw_set_colour(c_black);
}
draw_set_font(smallfontfornames);
draw_text(mo_x, mo_y, mo_str);

var hp_hb = (hp / max_hp) * 100;
draw_healthbar(5, 465, 105, 475, hp_hb, c_red, c_lime, c_lime, 0, true, true);

var stamina_hb = (stamina / max_stamina) * 100;
draw_healthbar(5, 465 - 12, 105, 475 - 12, stamina_hb, c_red, c_aqua, c_aqua, 0, true, true);