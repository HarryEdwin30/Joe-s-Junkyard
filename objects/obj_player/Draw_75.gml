if (!obj_master.draw_pause_menu) {
	var hp_hb = (hp / max_hp) * 1.5;
    var alpha = 1 - hp_hb;
    draw_sprite_ext(spr_pain, 0, 0, 0, 1, 1, 0, c_white, alpha);
}