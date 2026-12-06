if (draw_gui) {
    var mguix = device_mouse_x_to_gui(0);
    var mguiy = device_mouse_y_to_gui(0);
    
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
    
    //border boxoxoxoxoxoxox
    
    var x1 = gui_x;
    var y1 = gui_y;
    var x2 = x1 + 200;
    var y2 = y1 + 100;
    
    draw_set_colour(c_black);
    draw_rectangle(x1, y1, x2, y2, false);
    draw_set_colour(c_red);
    draw_rectangle(x1, y1, x2, y2, true);
    
    //draw survivor name at top
    
    draw_set_font(backpackfont);
    var name_x = gui_x + 1;
    var name_y = gui_y;
    draw_text(name_x, name_y, name);
    
    //ask to join squad button
    
    var b0str = "Ask to join squad";
    
    var b0x1 = gui_x + 3;
    var b0y1 = gui_y + 30;
    var b0x2 = b0x1 + 103;
    var b0y2 = b0y1 + 24;
    
    var b0hovered = false;
    
    if (point_in_rectangle(mguix, mguiy, b0x1, b0y1, b0x2, b0y2)) {
    	b0hovered = true;
        if (mouse_check_button_pressed(mb_left)) {
            switch_to_player_team();
        }
    }
    
    if (b0hovered) {
    	draw_set_colour(c_red);
    } else {
        draw_set_colour(c_black);
    }
    draw_rectangle(b0x1, b0y1, b0x2, b0y2, false);
    draw_set_colour(c_red);
    draw_rectangle(b0x1, b0y1, b0x2, b0y2, true);
    
    var b0strx = b0x1;
    var b0stry = b0y1;
    
    if (b0hovered) {
    	draw_set_colour(c_black);
    } else {
        draw_set_colour(c_red);
    }
    draw_set_font(backpackfont2);
    draw_text(b0strx, b0stry, b0str);
}