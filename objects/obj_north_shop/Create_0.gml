mode = "Buy"; //buy or sell
storage = "Base"; //backpack or base

our_storage = obj_north_supplies;

my_scrap = obj_backpack.scrap + obj_supplies_depot.scrap;

dbs = 0;
dscrap = 0;
drev_ammo = 0;
dsho_ammo = 0;
drif_ammo = 0;

bs_cost = 10;
rev_ammo_cost = 2;
sho_ammo_cost = 2;
rif_ammo_cost = 15;

revcost = 100;
shocost = 100;
rifcost = 100;

gui_x = 150;
gui_y = 100;

draw_gui = false;
draw_outline = false;

drop_rapid_delay_max = 15;
drop_rapid_delay = drop_rapid_delay_max;
time_between_rapid_drops_max = 3;
time_between_rapid_drops = time_between_rapid_drops_max;

la_peace = function(add, reserve) {
    if (!mouse_check_button(mb_left) and !mouse_check_button(mb_right)) {
        drop_rapid_delay = drop_rapid_delay_max;
    }
    
    if mouse_check_button_pressed(mb_left){
        if (add < reserve) {
            add += 1;
            audio_play_sound(item_subtract, 0, false);
        }
    }
    
    if mouse_check_button_pressed(mb_middle){
        if (add < reserve) {
            add = reserve;
            audio_play_sound(item_subtract, 0, false);
        } else {
            add = 0;
            audio_play_sound(item_add_back, 0, false);
        }
    }
    if mouse_check_button(mb_left){
        if drop_rapid_delay > 0 drop_rapid_delay -= 1;
        
        if drop_rapid_delay <= 0{
            time_between_rapid_drops -= 1;
            if time_between_rapid_drops <= 0{
                time_between_rapid_drops = time_between_rapid_drops_max;
                if (add < reserve) {
                    add += 1;
                    audio_play_sound(item_subtract, 0, false);
                }
            }
        }
    }
    if mouse_check_button_pressed(mb_right){
        if (add > 0) {
            add -= 1;
            audio_play_sound(item_add_back, 0, false);
        }
    }
    if mouse_check_button(mb_right){
        if drop_rapid_delay > 0 drop_rapid_delay -= 1;
        
        if drop_rapid_delay <= 0{
            time_between_rapid_drops -= 1;
            if time_between_rapid_drops <= 0{
                time_between_rapid_drops = time_between_rapid_drops_max;
                if (add > 0) {
                    add -= 1;
                    audio_play_sound(item_add_back, 0, false);
                }
            }
        }
    }
    return add;
}

add_dstuff = function() {
    return dbs + drev_ammo + dsho_ammo + drif_ammo;
}

reset_dstuff = function() {
    dbs = 0;
    drev_ammo = 0;
    dsho_ammo = 0;
    drif_ammo = 0;
}

purchase = function(cost) {
    var backpack_loss = 0;
    var depot_loss = 0;
    if (obj_backpack.scrap - cost < 0) {
        cost -= obj_backpack.scrap;
    	backpack_loss = obj_backpack.scrap;
        if (obj_supplies_depot.scrap - cost < 0) {
            audio_play_sound(cant_do_that, 0, false);
        	return false;
        } else {
            depot_loss = cost;
        }
    } else {
        backpack_loss = cost;
    }
    obj_backpack.scrap -= backpack_loss;
    obj_supplies_depot.scrap -= depot_loss;
    audio_play_sound(buysound, 0, false);
    return true;
}

get_total_cost = function() {
    var bs_total = dbs * bs_cost;
    var rev_ammo_total = drev_ammo * rev_ammo_cost;
    var sho_ammo_total = dsho_ammo * sho_ammo_cost;
    var rif_ammo_total = drif_ammo * rif_ammo_cost;
    
    var total = bs_total + rev_ammo_total + sho_ammo_total + rif_ammo_total;
    
    if (mode == "Sell") {
    	if (total > our_storage.scrap) {
        	total = our_storage.scrap;
        }
    }
    return total;
}

get_new_weight = function() {
    if (mode == "Buy") {
        var bsw = dbs * obj_backpack.bs_weight;
        var rev_ammow = drev_ammo;
        var sho_ammow = dsho_ammo;
        var rif_ammow = drif_ammo * obj_backpack.rif_ammo_weight;
        
        var total = bsw + rev_ammow + sho_ammow + rif_ammow;
        var new_w = obj_backpack.weight + total;
        return new_w;
    } else {
        var bsw = dbs * obj_backpack.bs_weight;
        var rev_ammow = drev_ammo;
        var sho_ammow = dsho_ammo;
        var rif_ammow = drif_ammo * obj_backpack.rif_ammo_weight;
        
        var total = bsw + rev_ammow + sho_ammow + rif_ammow;
        var new_w = obj_backpack.weight - total;
        return new_w;
    }
}

purchase_items = function() {
    var stor;
    var gunstor;
    if (storage == "Backpack") {
    	stor = obj_backpack;
        gunstor = obj_backpack;
        if (get_new_weight() > obj_backpack.max_weight) {
        	return;
        }
    } else {
        stor = obj_supplies_depot;
        gunstor = obj_ammo_depot;
    }
    
    stor.bs += dbs;
    gunstor.rev_ammo += drev_ammo;
    gunstor.sho_ammo += dsho_ammo;
    gunstor.rif_ammo += drif_ammo;
    
    our_storage.bs -= dbs;
    our_storage.rev_ammo -= drev_ammo;
    our_storage.sho_ammo -= dsho_ammo;
    our_storage.rif_ammo -= drif_ammo;
    reset_dstuff();
}

sell_items = function() {
    if (add_dstuff() <= 0) {
    	audio_play_sound(cant_do_that, 0, false);
    } else {
        audio_play_sound(buysound, 0, false);
    }
    var stor;
    var gunstor;
    if (storage == "Backpack") {
    	stor = obj_backpack;
        gunstor = obj_backpack;
        if (get_new_weight() > obj_backpack.max_weight) {
        	return;
        }
    } else {
        stor = obj_supplies_depot;
        gunstor = obj_ammo_depot;
    }
    
    stor.bs -= dbs;
    gunstor.rev_ammo -= drev_ammo;
    gunstor.sho_ammo -= dsho_ammo;
    gunstor.rif_ammo -= drif_ammo;
    
    our_storage.bs += dbs;
    our_storage.rev_ammo += drev_ammo;
    our_storage.sho_ammo += dsho_ammo;
    our_storage.rif_ammo += drif_ammo;
    
    var pay = get_total_cost();
    
    our_storage.scrap -= pay;
    obj_supplies_depot.scrap += pay;
    
    reset_dstuff();
}