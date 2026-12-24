var logo = spr_logo;
if (delay < 175) {
	draw_sprite(spr_logo, 0, 0, 0);
}

if (delay <= 0) {
    var mguix = device_mouse_x_to_gui(0);
    var mguiy = device_mouse_y_to_gui(0);
    
    //quit button
    
    
    
    //new game button
    
    var ngx1 = 10;
    var ngy1 = 150;
    var ngx2 = ngx1 + 140;
    var ngy2 = ngy1 + 40;
    
    var nghover = false;
    
    if (point_in_rectangle(mguix, mguiy, ngx1, ngy1, ngx2, ngy2)) {
    	nghover = true;
        if (mouse_check_button_pressed(mb_left)) {
            audio_play_sound(item_add_back, 0, false);
        	if (draw_game_settings) {
            	draw_game_settings = false;
            } else {
                draw_game_settings = true;
            }
        }
    }
    
    if (nghover) {
    	draw_set_colour(c_red);
    } else {
        draw_set_colour(c_black);
    }
    draw_rectangle(ngx1, ngy1, ngx2, ngy2, false);
    draw_set_colour(c_red);
    draw_rectangle(ngx1, ngy1, ngx2, ngy2, true);
    
    var ngstr = "Start New Game";
    if (nghover) {
    	draw_set_colour(c_black);
    } else {
        draw_set_colour(c_red);
    }
    draw_set_font(backpackfont);
    draw_text(ngx1 + 3, ngy1 + 1, ngstr);
    
    //load button
    
    var lgx1 = 10;
    var lgy1 = ngy2 + 10;
    var lgx2 = lgx1 + 153;
    var lgy2 = lgy1 + 40;
    
    var lghover = false;
    
    if (point_in_rectangle(mguix, mguiy, lgx1, lgy1, lgx2, lgy2)) {
    	lghover = true;
        if (mouse_check_button_pressed(mb_left)) {
        	load_game();
        }
    }
    
    if (lghover) {
    	draw_set_colour(c_red);
    } else {
        draw_set_colour(c_black);
    }
    draw_rectangle(lgx1, lgy1, lgx2, lgy2, false);
    draw_set_colour(c_red);
    draw_rectangle(lgx1, lgy1, lgx2, lgy2, true);
    
    var lgstr = "Load Saved Game";
    if (lghover) {
    	draw_set_colour(c_black);
    } else {
        draw_set_colour(c_red);
    }
    draw_set_font(backpackfont);
    draw_text(lgx1 + 3, lgy1 + 1, lgstr);
    
    if (draw_game_settings) {
        var playx1 = ngx2 + 10;
        var playy1 = ngy1;
        var playx2 = playx1 + 50;
        var playy2 = playy1 + 25;
        
        var playhover = false;
        
        if (point_in_rectangle(mguix, mguiy, playx1, playy1, playx2, playy2)) {
        	playhover = true;
            if (mouse_check_button_pressed(mb_left)) {
                audio_play_sound(bp_select, 0, false);
                global.hardcore = false;
            	new_game();
            }
        }
        
        if (playhover) {
    	draw_set_colour(c_red);
        } else {
            draw_set_colour(c_black);
        }
        draw_rectangle(playx1, playy1, playx2, playy2, false);
        draw_set_colour(c_red);
        draw_rectangle(playx1, playy1, playx2, playy2, true);
        
        var playstr = "Play";
        draw_set_font(fancyfont);
        if (playhover) {
        	draw_set_colour(c_black);
        } else {
            draw_set_colour(c_red);
        }
        draw_text(playx1 + 13, playy1 + 1, playstr);
        
        var play2x1 = playx2 + 10;
        var play2y1 = playy1;
        var play2x2 = play2x1 + 87;
        var play2y2 = play2y1 + 25;
        
        var play2hover = false;
        
        if (point_in_rectangle(mguix, mguiy, play2x1, play2y1, play2x2, play2y2)) {
        	play2hover = true;
            draw_set_colour(c_red);
            draw_set_font(smallfontfornames);
            draw_text(play2x2 + 5, play2y1, "Death is final.");
            if (mouse_check_button_pressed(mb_left)) {
                audio_play_sound(bp_select, 0, false);
                global.hardcore = true;
            	new_game();
            }
        }
        
        if (play2hover) {
    	draw_set_colour(c_red);
        } else {
            draw_set_colour(c_black);
        }
        draw_rectangle(play2x1, play2y1, play2x2, play2y2, false);
        draw_set_colour(c_red);
        draw_rectangle(play2x1, play2y1, play2x2, play2y2, true);
        
        var play2str = "Play Hardcore";
        draw_set_font(fancyfont);
        if (play2hover) {
        	draw_set_colour(c_black);
        } else {
            draw_set_colour(c_red);
        }
        draw_text(play2x1 + 5, play2y1 + 1, play2str);
    }
}