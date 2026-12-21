mode = "Buy"; //buy or sell
storage = "Backpack"; //backpack or base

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