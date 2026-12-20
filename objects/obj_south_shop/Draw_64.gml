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
    var y2 = y1 + 300;
    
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
    var modey1 = y1 + 5;
    
    var modex2 = modex1 + 40;
    var modey2 = modey1 + 22;
    
    var modehover = false;
    
    if (point_in_rectangle(mguix, mguiy, modex1, modey1, modex2, modey2)) {
    	modehover = true;
        if (mouse_check_button_pressed(mb_left)) {
        	if (mode == "buy") {
            	mode = "sell";
            } else {
                mode = "buy";
            }
        }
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
    
    var actionx1 = x1 + 200;
    var actiony1 = y1 + 10;
    var actionx2 = actionx1 + 30;
    var actiony2 = actiony1 + 25;
    
    var actionhover = false;
    
    if (point_in_rectangle(mguix, mguiy, actionx1, actiony1, actionx2, actiony2)) {
    	actionhover = true;
    }
    
    draw_set_colour(c_black);
    if (actionhover) {
    	draw_set_colour(c_red)
    }
    draw_rectangle(actionx1, actiony1, actionx2, actiony2, false);
    draw_set_colour(c_red);
    draw_rectangle(actionx1, actiony1, actionx2, actiony2, true);
    
    var actionstr = mode;
    var actionstrx = actionx1 + 3;
    var actionstry = actiony1 + 1;
    
    draw_set_colour(c_red);
    if (actionhover) {
    	draw_set_colour(c_black);
    }
    draw_text(actionstrx, actionstry, actionstr);
    
    var storx1 = x1 + 200;
    var story1 = y1 + 100;
    var storx2 = storx1 + 105;
    var story2 = story1 + 42;
    
    var storhover = false;
    
    if (point_in_rectangle(mguix, mguiy, storx1, story1, storx2, story2)) {
    	storhover = true;
        if (mouse_check_button_pressed(mb_left)) {
        	if (storage == "backpack") {
            	storage = "base";
            } else {
                storage = "backpack";
            }
        }
    }
    
    draw_set_colour(c_black);
    if (storhover) {
    	draw_set_colour(c_red)
    }
    draw_rectangle(storx1, story1, storx2, story2, false);
    draw_set_colour(c_red);
    draw_rectangle(storx1, story1, storx2, story2, true);
    
    var storstr = "Change Storage:";
    var storstrx = storx1 + 2;
    var storstry = story1 + 1;
    var storstr2 = storage;
    var storstr2x = storx1 + 2;
    var storstr2y = story1 + 18;
    
    draw_set_colour(c_red);
    if (storhover) {
    	draw_set_colour(c_black);
    }
    draw_text(storstrx, storstry, storstr);
    draw_text(storstr2x, storstr2y, storstr2);
    
    if (mode == "buy") {
        
        var buttonx = x1 + 150
        
        //bs
        
        var bsstr = "Beef Stew: " + string(obj_south_supplies.bs);
        var bsstrx = x1 + 5;
        var bsstry = y1 + 50;
        
        draw_set_colour(c_red);
        draw_text(bsstrx, bsstry, bsstr);
        
        var b0x1 = buttonx;
        var b0y1 = bsstry;
        var b0x2 = b0x1 + 16;
        var b0y2 = b0y1 + 16;
        
        var b0img = 0;
        
        if (point_in_rectangle(mguix, mguiy, b0x1, b0y1, b0x2, b0y2)) {
        	b0img = 1;
            var reserve = obj_south_supplies.bs;
            dbs = la_peace(dbs, reserve);
        }
        
        draw_sprite(spr_drop_button, b0img, b0x1, b0y1);
        
        var dbsx = buttonx + 20;
        var dbsy = bsstry;
        var dbsstr = "+" + string(dbs);
        
        if (dbs > 0) {
        	draw_text(dbsx, dbsy, dbsstr);
        }
        
        var storedbs;
        
        if (storage == "backpack") {
        	storedbs = obj_backpack.bs;
        } else {
            storedbs = obj_supplies_depot.bs;
        }
        
        var mybsx = dbsx + 45;
        var mybsy = bsstry;
        var mybsstr = "Stored: " + string(storedbs);
        
        draw_text(mybsx, mybsy, mybsstr);
        
        //scrap
        
        var scrapstr = "Scrap: " + string(obj_south_supplies.scrap);
        var scrapstrx = x1 + 5;
        var scrapstry = bsstry + 20;
        
        draw_set_colour(c_red);
        draw_text(scrapstrx, scrapstry, scrapstr);
        
        var b1x1 = buttonx;
        var b1y1 = scrapstry;
        var b1x2 = b1x1 + 16;
        var b1y2 = b1y1 + 16;
        
        var b1img = 0;
        
        if (point_in_rectangle(mguix, mguiy, b1x1, b1y1, b1x2, b1y2)) {
        	b1img = 1;
            var reserve = obj_south_supplies.scrap;
            dscrap = la_peace(dscrap, reserve);
        }
        
        draw_sprite(spr_drop_button, b1img, b1x1, b1y1);
        
        var dscrapx = buttonx + 20;
        var dscrapy = scrapstry;
        var dscrapstr = "+" + string(dscrap);
        
        if (dscrap > 0) {
        	draw_text(dscrapx, dscrapy, dscrapstr);
        }
        
        var storedscrap;
        
        if (storage == "backpack") {
        	storedscrap = obj_backpack.scrap;
        } else {
            storedscrap = obj_supplies_depot.scrap;
        }
        
        var myscrapx = dscrapx + 45;
        var myscrapy = scrapstry;
        var myscrapstr = "Stored: " + string(storedscrap);
        
        draw_text(myscrapx, myscrapy, myscrapstr);
        
        //revammo
        
        var revammostr = "Revolver Ammo: " + string(obj_south_supplies.rev_ammo);
        var revammostrx = x1 + 5;
        var revammostry = scrapstry + 20;
        
        draw_set_colour(c_red);
        draw_text(revammostrx, revammostry, revammostr);
        
        //shoammo
        
        var shoammostr = "Shotgun Ammo: " + string(obj_south_supplies.sho_ammo);
        var shoammostrx = x1 + 5;
        var shoammostry = revammostry + 20;
        
        draw_set_colour(c_red);
        draw_text(shoammostrx, shoammostry, shoammostr);
        
        //rifammo
        
        var rifammostr = "Rifle Ammo: " + string(obj_south_supplies.rif_ammo);
        var rifammostrx = x1 + 5;
        var rifammostry = shoammostry + 20;
        
        draw_set_colour(c_red);
        draw_text(rifammostrx, rifammostry, rifammostr);
    }
}