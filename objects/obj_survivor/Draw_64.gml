if (draw_gui) {
	if (keyboard_check_pressed(vk_tab)) {
    	obj_player.can_move = true;
        can_move = true;
    	draw_gui = false;
        global.menu = false;
    }
    /*
     * you need to be able to:
     * see healthbar
     * ask to join or leave squad
     * responses, and opening message
     * */
    
    var x1 = 200;
    var y1 = 200;
    var x2 = x1 + 200;
    var y2 = y1 + 100;
    
    draw_set_colour(c_black);
    draw_rectangle(x1, y1, x2, y2, false);
    draw_set_colour(c_red);
    draw_rectangle(x1, y1, x2, y2, true);
    
    draw_set_font(backpackfont);
    var name_x = x1 + 1;
    var name_y = y1;
    draw_text(name_x, name_y, name);
}