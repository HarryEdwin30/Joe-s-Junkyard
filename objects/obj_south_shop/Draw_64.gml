if (draw_gui) {
    var mguix = device_mouse_x_to_gui(0);
    var mguiy = device_mouse_y_to_gui(0);
    
    if (keyboard_check_pressed(vk_tab)) {
    	obj_player.can_move = true;
    	draw_gui = false;
        global.menu = false;
        audio_play_sound(chest_close, 0, false);
    }
    
    var x1 = gui_x;
    var y1 = gui_y;
    var x2 = x1 + 350;
    var y2 = y1 + 100;
    
    draw_set_colour(c_black);
    draw_rectangle(x1, y1, x2, y2, false);
    draw_set_colour(c_red);
    draw_rectangle(x1, y1, x2, y2, true);
    
    draw_set_font(backpackfont);
    var titlestr = "Shop";
    
    var titlex = x1 + 3;
    var titley = y1;
    
    draw_text(titlex, titley, titlestr);
    
    var modex1 = x1 + 100;
    var modey1 = y1 + 5
    ;
    var modex2 = modex1 + 40;
    var modey2 = modey1 + 22;
    
    var modehover = false;
    
    if (point_in_rectangle(mguix, mguiy, modex1, modey1, modex2, modey2)) {
    	modehover = true;
    }
    
    draw_set_colour(c_black);
    if (modehover) {
    	draw_set_colour(c_red)
    }
    draw_rectangle(modex1, modey1, modex2, modey2, false);
    draw_set_colour(c_red);
    draw_rectangle(modex1, modey1, modex2, modey2, true);
    
    draw_set_font(backpackfont2);
    var modestr = "Mode";
    var modestrx = modex1 + 3;
    var modestry = modey1;
    draw_set_colour(c_red);
    if (modehover) {
    	draw_set_colour(c_black);
    }
    draw_text(modestrx, modestry, modestr);
    
    var 
}