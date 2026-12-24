var mguix = device_mouse_x_to_gui(0);
var mguiy = device_mouse_y_to_gui(0);

if show_stats{
    draw_set_colour(c_white);
    draw_set_font(fancyfont);
    draw_text(0, 0, "press f1 to hide/open dev stats");
    draw_text(0, 20, "FPS: " + string(fps_real));
    if (global.game_started) {
        draw_text(0, 40, "Zombies: " + string(global.zombies));
        if instance_exists(obj_ai_director){
            if obj_ai_director.enabled = true draw_text(0, 60, "AI Director enabled   (f2)");
                else draw_text(0, 60, "AI Director disabled   (f2)");
        }
        else draw_text(0, 60, "AI Director disabled   (f2)");
        if global.godmode = true{
            draw_text(0, 80, "Godmode on   (ctrl + g)");
        }
        else draw_text(0, 80, "Godmode off   (ctrl + g)");
            
        if global.invisible = true{
            draw_text(0, 100, "Invisible on   (ctrl + i)");
        }
        else draw_text(0, 100, "Invisible off   (ctrl + i)");
            
        if (global.zombie_omniscience) {
        	draw_text(0, 120, "Omniscience on   (ctrl + o)");
        }
        else {
        	draw_text(0, 120, "Omniscience off   (ctrl + o)");
        }
        if (global.see_all) {
        	draw_text(0, 140, "See All on    (ctrl + l)");
        }
        else {
        	draw_text(0, 140, "See All off   (ctrl + l)");
        }
        draw_text(0, 160, "Spawn mode: " + string(spawn_mode) + "   (ctrl + m)");
        draw_text(0, 180, "Spawn type: " + string(types[type_to_spawn]) + "   (ctrl + arrow left/right)");
        draw_text(0, 200, "Kill all: (ctrl + k)");
        draw_text(0, 220, "Give all weapons and/or refill: (ctrl + c)");
    }
}

if (draw_pause_menu) {
    if (!global.game_started) {
    	global.menu = false;
        draw_pause_menu = false;
        global.pause = false;
    }
    
    var width = 100;
    var height = 100;
    
    var x1 = 320 - width / 2;
    var y1 = 240 - height / 2;
    var x2 = x1 + width;
    var y2 = y1 + height;
    
    draw_set_colour(c_black);
    draw_rectangle(x1, y1, x2, y2, false);
    draw_set_colour(c_red);
    draw_rectangle(x1, y1, x2, y2, true);
    
    var mmwidth = 75;
	var mmx1 = x1 + width / 2 - mmwidth / 2;
    var mmy1 = y1 + 15;
    var mmx2 = mmx1 + mmwidth;
    var mmy2 = mmy1 + 25;
    
    var mmhover = false;
    
    if (point_in_rectangle(mguix, mguiy, mmx1, mmy1, mmx2, mmy2)) {
    	mmhover = true;
        if (mouse_check_button_pressed(mb_left)) {
            audio_play_sound(item_add_back, 0, false);
        	if (draw_main_menu_warning) {
            	draw_main_menu_warning = false;
            } else {
                draw_main_menu_warning = true;
            }
        }
    }
    
    if (mmhover) {
    	draw_set_colour(c_red);
    } else {
        draw_set_colour(c_black);
    }
    draw_rectangle(mmx1, mmy1, mmx2, mmy2, false);
    draw_set_colour(c_red);
    draw_rectangle(mmx1, mmy1, mmx2, mmy2, true);
    
    if (mmhover) {
    	draw_set_colour(c_black);
    } else {
        draw_set_colour(c_red);
    }
    draw_set_font(fancyfont);
    draw_text(mmx1 + 5, mmy1 + 1, "Main Menu");
    
    if (draw_main_menu_warning) {
        draw_quit_warning = false;
    	var wx1 = mmx1 - 120;
        var wy1 = mmy1 - 10;
        var wx2 = wx1 + 100;
        var wy2 = wy1 + 55;
        
        draw_set_colour(c_black);
        draw_rectangle(wx1, wy1, wx2, wy2, false);
        draw_set_colour(c_red);
        draw_rectangle(wx1, wy1, wx2, wy2, true);
        
        draw_set_font(fancyfont);
        
        draw_text(wx1 + 30, wy1, "Really?");
        
        var yx1 = wx1 + 10;
        var yy1 = wy1 + 25;
        var yx2 = yx1 + 30;
        var yy2 = yy1 + 22;
        
        var yhover = false;
        
        if (point_in_rectangle(mguix, mguiy, yx1, yy1, yx2, yy2)) {
        	yhover = true;
            if (mouse_check_button_pressed(mb_left)) {
                audio_stop_all();
            	audio_play_sound(bp_select, 0, false);
                move_to_menu();
            }
        }
        
        if (yhover) {
        	draw_set_colour(c_red);
        } else {
            draw_set_colour(c_black);
        }
        draw_rectangle(yx1, yy1, yx2, yy2, false);
        draw_set_colour(c_red);
        draw_rectangle(yx1, yy1, yx2, yy2, true);
        
        draw_set_colour(c_red);
        if (yhover) {
        	draw_set_colour(c_black);
        }
        
        draw_text(yx1 + 5, yy1 + 1, "Yes");
        
        //no
        
        var nx1 = yx2 + 20;
        var ny1 = yy1;
        var nx2 = nx1 + 30;
        var ny2 = ny1 + 22;
        
        var nhover = false;
        
        if (point_in_rectangle(mguix, mguiy, nx1, ny1, nx2, ny2)) {
        	nhover = true;
            if (mouse_check_button_pressed(mb_left)) {
            	audio_play_sound(item_add_back, 0, false);
                draw_main_menu_warning = false;
            }
        }
        
        if (nhover) {
        	draw_set_colour(c_red);
        } else {
            draw_set_colour(c_black);
        }
        draw_rectangle(nx1, ny1, nx2, ny2, false);
        draw_set_colour(c_red);
        draw_rectangle(nx1, ny1, nx2, ny2, true);
        
        draw_set_colour(c_red);
        if (nhover) {
        	draw_set_colour(c_black);
        }
        
        draw_text(nx1 + 8, ny1 + 1, "No");
    }
    
    //controls button
    
    var cx1 = mmx1;
    var cy1 = mmy2 + 10;
    var cx2 = cx1 + 75;
    var cy2 = cy1 + 25;
    
    var chover = false;
    
    if (point_in_rectangle(mguix, mguiy, cx1, cy1, cx2, cy2)) {
    	chover = true;
        if (mouse_check_button_pressed(mb_left)) {
            audio_play_sound(item_add_back, 0, false);
            if (draw_controls) {
            	draw_controls = false;
            } else {
                draw_controls = true;
            }
        }
    }
    
    if (chover) {
    	draw_set_colour(c_red);
    } else {
        draw_set_colour(c_black);
    }
    draw_rectangle(cx1, cy1, cx2, cy2, false);
    draw_set_colour(c_red);
    draw_rectangle(cx1, cy1, cx2, cy2, true);
    
    if (chover) {
    	draw_set_colour(c_black);
    } else {
        draw_set_colour(c_red);
    }
    draw_set_font(fancyfont);
    draw_text(cx1 + 13, cy1 + 1, "Controls");
} else {
    draw_controls = false;
    draw_main_menu_warning = false;
    draw_quit_warning = false;
}

if (draw_controls) {
    var conx1 = 380;
    var cony1 = 70;
    var conx2 = conx1 + 250;
    var cony2 = cony1 + 345;
    
    draw_set_colour(c_black);
    draw_rectangle(conx1, cony1, conx2, cony2, false);
    draw_set_colour(c_red);
    draw_rectangle(conx1, cony1, conx2, cony2, true);
    
    
    var strx = conx1 + 10;
    var space = 20;
    
    draw_set_colour(c_red);
    draw_set_font(fancyfont);
    
    var gamey = cony1 + 5;
    draw_set_font(backpackfont);
    draw_text(strx, gamey, "---Game---");
    
    draw_set_font(fancyfont);
    var str0y = gamey + space + 10;
    draw_text(strx, str0y, "-Fire: left click");
    
    var str1y = str0y + space;
    draw_text(strx, str1y, "-Interact: right click");
    
    var str2y = str1y + space;
    draw_text(strx, str2y, "-Interact with doors: space");
    
    var str3y = str2y + space;
    draw_text(strx, str3y, "-Interact with windows: hold space");
    
    var str4y = str3y + space;
    draw_text(strx, str4y, "-Weapons: 1-4");
    
    var str5y = str4y + space;
    draw_text(strx, str5y, "-Backpack: tab");
    
    var str6y = str5y + space;
    draw_text(strx, str6y, "-Push zombies: space");
    
    var str7y = str6y + space;
    draw_text(strx, str7y, "-Change squad orders: up/down arrows");
    
    var str8y = str7y + space;
    draw_text(strx, str8y, "-Sprint: shift");
    
    draw_set_font(backpackfont);
    var uiy = str8y + space + 10;
    draw_text(strx, uiy, "---UI---");
    
    draw_set_font(fancyfont)
    var str18y = uiy + space + 10;
    draw_text(strx, str18y, "-Go back: tab");
    
    var str19y = str18y + space;
    draw_text(strx, str19y, "-Add: left click");
    
    var str20y = str19y + space;
    draw_text(strx, str20y, "-Subtract: right click");
    
    var str21y = str20y + space;
    draw_text(strx, str21y, "-Add/subtract all: middle mouse");
}