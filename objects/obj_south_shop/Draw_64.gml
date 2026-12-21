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
    
    var modex1 = x1 + 60;
    var modey1 = y1 + 6;
    
    var modex2 = modex1 + 40;
    var modey2 = modey1 + 22;
    
    var modehover = false;
    
    if (point_in_rectangle(mguix, mguiy, modex1, modey1, modex2, modey2)) {
    	modehover = true;
        if (mouse_check_button_pressed(mb_left)) {
        	if (mode == "Buy") {
            	mode = "Sell";
            } else {
                mode = "Buy";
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
    
    var actionx1 = x1 + 270;
    var actiony1 = y1 + 225;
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
    var story1 = y1 + 170;
    var storx2 = storx1 + 105;
    var story2 = story1 + 42;
    
    var storhover = false;
    
    if (point_in_rectangle(mguix, mguiy, storx1, story1, storx2, story2)) {
    	storhover = true;
        if (mouse_check_button_pressed(mb_left)) {
        	if (storage == "Backpack") {
            	storage = "Base";
            } else {
                storage = "Backpack";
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
    
    if (mode == "Buy") {
        
        var buttonx = x1 + 140;
        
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
        
        if (storage == "Backpack") {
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
        
        if (storage == "Backpack") {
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
        
        var b2x1 = buttonx;
        var b2y1 = revammostry;
        var b2x2 = b2x1 + 16;
        var b2y2 = b2y1 + 16;
        
        var b2img = 0;
        
        if (point_in_rectangle(mguix, mguiy, b2x1, b2y1, b2x2, b2y2)) {
        	b2img = 1;
            var reserve = obj_south_supplies.rev_ammo;
            drev_ammo = la_peace(drev_ammo, reserve);
        }
        
        draw_sprite(spr_drop_button, b2img, b2x1, b2y1);
        
        var drevammox = buttonx + 20;
        var drevammoy = revammostry;
        var drevammostr = "+" + string(drev_ammo);
        
        if (drev_ammo > 0) {
        	draw_text(drevammox, drevammoy, drevammostr);
        }
        
        var storedrevammo;
        
        if (storage == "Backpack") {
        	storedrevammo = obj_backpack.rev_ammo;
        } else {
            storedrevammo = obj_ammo_depot.rev_ammo;
        }
        
        var myrevammox = drevammox + 45;
        var myrevammoy = revammostry;
        var myrevammostr = "Stored: " + string(storedrevammo);
        
        draw_text(myrevammox, myrevammoy, myrevammostr);
        
        //shoammo
        
        var shoammostr = "Shotgun Ammo: " + string(obj_south_supplies.sho_ammo);
        var shoammostrx = x1 + 5;
        var shoammostry = revammostry + 20;
        
        draw_set_colour(c_red);
        draw_text(shoammostrx, shoammostry, shoammostr);
        
        var b3x1 = buttonx;
        var b3y1 = shoammostry;
        var b3x2 = b3x1 + 16;
        var b3y2 = b3y1 + 16;
        
        var b3img = 0;
        
        if (point_in_rectangle(mguix, mguiy, b3x1, b3y1, b3x2, b3y2)) {
        	b3img = 1;
            var reserve = obj_south_supplies.sho_ammo;
            dsho_ammo = la_peace(dsho_ammo, reserve);
        }
        
        draw_sprite(spr_drop_button, b3img, b3x1, b3y1);
        
        var dshoammox = buttonx + 20;
        var dshoammoy = shoammostry;
        var dshoammostr = "+" + string(dsho_ammo);
        
        if (dsho_ammo > 0) {
        	draw_text(dshoammox, dshoammoy, dshoammostr);
        }
        
        var storedshoammo;
        
        if (storage == "Backpack") {
        	storedshoammo = obj_backpack.sho_ammo;
        } else {
            storedshoammo = obj_ammo_depot.sho_ammo;
        }
        
        var myshoammox = dshoammox + 45;
        var myshoammoy = shoammostry;
        var myshoammostr = "Stored: " + string(storedshoammo);
        
        draw_text(myshoammox, myshoammoy, myshoammostr);
        
        //rifammo
        
        var rifammostr = "Rifle Ammo: " + string(obj_south_supplies.rif_ammo);
        var rifammostrx = x1 + 5;
        var rifammostry = shoammostry + 20;
        
        draw_set_colour(c_red);
        draw_text(rifammostrx, rifammostry, rifammostr);
        
        var b4x1 = buttonx;
        var b4y1 = rifammostry;
        var b4x2 = b4x1 + 16;
        var b4y2 = b4y1 + 16;
        
        var b4img = 0;
        
        if (point_in_rectangle(mguix, mguiy, b4x1, b4y1, b4x2, b4y2)) {
        	b4img = 1;
            var reserve = obj_south_supplies.rif_ammo;
            drif_ammo = la_peace(drif_ammo, reserve);
        }
        
        draw_sprite(spr_drop_button, b4img, b4x1, b4y1);
        
        var drifammox = buttonx + 20;
        var drifammoy = rifammostry;
        var drifammostr = "+" + string(drif_ammo);
        
        if (drif_ammo > 0) {
        	draw_text(drifammox, drifammoy, drifammostr);
        }
        
        var storedrifammo;
        
        if (storage == "Backpack") {
        	storedrifammo = obj_backpack.rif_ammo;
        } else {
            storedrifammo = obj_ammo_depot.rif_ammo;
        }
        
        var myrifammox = drifammox + 45;
        var myrifammoy = rifammostry;
        var myrifammostr = "Stored: " + string(storedrifammo);
        
        draw_text(myrifammox, myrifammoy, myrifammostr);
        
        //revolver
        
        var buybx = x1 + 65;
        
        var revstr = "Revolver";
        var revstrx = x1 + 5;
        var revstry = rifammostry + 40;
        
        draw_set_colour(c_red);
        draw_text(revstrx, revstry, revstr);
        
        var b5x1 = buybx;
        var b5y1 = revstry;
        var b5x2 = b5x1 + 30;
        var b5y2 = b5y1 + 25;
        
        var b5hover = false;
        
        if (point_in_rectangle(mguix, mguiy, b5x1, b5y1, b5x2, b5y2)) {
        	b5hover = true;
        }
        
        draw_set_colour(c_black);
        if (b5hover) {
        	draw_set_colour(c_red)
        }
        draw_rectangle(b5x1, b5y1, b5x2, b5y2, false);
        draw_set_colour(c_red);
        draw_rectangle(b5x1, b5y1, b5x2, b5y2, true);
        
        var b5str = "Buy";
        var b5strx = b5x1 + 3;
        var b5stry = b5y1 + 1;
        
        draw_set_colour(c_red);
        if (b5hover) {
        	draw_set_colour(c_black);
        }
        draw_text(b5strx, b5stry, b5str);
        
        //shotgun
        
        var shostr = "Shotgun";
        var shostrx = x1 + 5;
        var shostry = revstry + 30;
        
        draw_set_colour(c_red);
        draw_text(shostrx, shostry, shostr);
        
        var b6x1 = buybx;
        var b6y1 = shostry;
        var b6x2 = b6x1 + 30;
        var b6y2 = b6y1 + 25;
        
        var b6hover = false;
        
        if (point_in_rectangle(mguix, mguiy, b6x1, b6y1, b6x2, b6y2)) {
        	b6hover = true;
        }
        
        draw_set_colour(c_black);
        if (b6hover) {
        	draw_set_colour(c_red)
        }
        draw_rectangle(b6x1, b6y1, b6x2, b6y2, false);
        draw_set_colour(c_red);
        draw_rectangle(b6x1, b6y1, b6x2, b6y2, true);
        
        var b6str = "Buy";
        var b6strx = b6x1 + 3;
        var b6stry = b6y1 + 1;
        
        draw_set_colour(c_red);
        if (b6hover) {
        	draw_set_colour(c_black);
        }
        draw_text(b6strx, b6stry, b6str);
        
        //rifle
        
        var rifstr = "Rifle";
        var rifstrx = x1 + 5;
        var rifstry = shostry + 30;
        
        draw_set_colour(c_red);
        draw_text(rifstrx, rifstry, rifstr);
        
        var b7x1 = buybx;
        var b7y1 = rifstry;
        var b7x2 = b7x1 + 30;
        var b7y2 = b7y1 + 25;
        
        var b7hover = false;
        
        if (point_in_rectangle(mguix, mguiy, b7x1, b7y1, b7x2, b7y2)) {
        	b7hover = true;
        }
        
        draw_set_colour(c_black);
        if (b7hover) {
        	draw_set_colour(c_red)
        }
        draw_rectangle(b7x1, b7y1, b7x2, b7y2, false);
        draw_set_colour(c_red);
        draw_rectangle(b7x1, b7y1, b7x2, b7y2, true);
        
        var b7str = "Buy";
        var b7strx = b7x1 + 3;
        var b7stry = b7y1 + 1;
        
        draw_set_colour(c_red);
        if (b7hover) {
        	draw_set_colour(c_black);
        }
        draw_text(b7strx, b7stry, b7str);
    }
}