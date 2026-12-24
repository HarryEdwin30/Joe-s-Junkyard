if (delay > 0) {
	delay -= 1;
    cursor_sprite = noone;
} else {
    cursor_sprite = spr_crosshair;
}
if (keyboard_check_pressed(vk_space)) {
	delay = 0;
}