rev_max_total_bullets = 30;
rev_max_bullets = 6;

sho_max_total_bullets = 16;
sho_max_bullets = 8;

rif_max_total_mags = 2;
rif_max_bullets = 30;

key = "weapon"

if (struct_exists(global.data, key)) {
	data = global.data[$ key];
}
else {
	data = {
        weapon_type: 0,
        rev_unlocked: false,
        sho_unlocked: false,
        rif_unlocked: false,
        rev_total_bullets: rev_max_total_bullets,
        rev_bullets_left: rev_max_bullets,
        sho_total_bullets_left: sho_max_total_bullets,
        sho_bullets_left: sho_max_bullets,
        rif_total_mags: rif_max_total_mags,
        rif_bullets_left: rif_max_bullets,
        fire_mode: 0
    }
}

weapon_type = data.weapon_type; //0 = no weapon, 1 = revolver, 2 = shotgun, 3 = rifle, 4 = melee

rev_unlocked = data.rev_unlocked;
sho_unlocked = data.sho_unlocked;
rif_unlocked = data.rif_unlocked;

rev_total_bullets = data.rev_total_bullets;
rev_bullets_left = data.rev_bullets_left;

sho_total_bullets_left = data.sho_total_bullets_left;
sho_bullets_left = data.sho_bullets_left;

fire_mode = data.fire_mode; //0 = full auto, 1 = semi auto this is for rif only
rif_total_mags = data.rif_total_mags;
rif_bullets_left = data.rif_bullets_left;

draw_sho_bullets = false;
draw_sho_bullets_delay_max = 1;
draw_sho_bullets_delay = draw_sho_bullets_delay_max;
draw_a_bullet_delay_max = 1;
draw_a_bullet_delay = draw_a_bullet_delay_max;

gun_x_distance_from_player = 8;
gun_y_distance_from_player = 3;

gun_start_x = obj_player.x + gun_x_distance_from_player;
gun_start_y = obj_player.y + gun_y_distance_from_player;

ham_charging = false;
ham_delay_max = 60;
ham_delay = 0;
ham_charge_up_sound_delay_max = 5;
ham_charge_up_sound_delay = 0;
ham_can_play_max_charge_sound = true;
ham_target_in_range = false;
ham_draw_target = false;
ham_target = undefined;
ham_charge_speed = 0.2;
ham_max_charge = 10;
ham_charge = 0;
ham_base_stamina_usage = 4;

rev_can_shoot = true;
rev_damage = 100;
rev_reload_delay_left = 0;
rev_reloading = false;
rev_max_reload_time = 10;
rev_reload_time_left = rev_max_reload_time;

sho_can_shoot = true;
pellet_points = [];
max_pellets = 8;
sho_shoot_delay_max = 60;
sho_shoot_delay = 0;
sho_reloading = false;
sho_max_reload_time = 15;
sho_reload_time_left = sho_max_reload_time;
sho_damage = 75; //(per pellet)
sho_reload_delay_left = 0;
sho_max_pen = 3;
sho_accuracy = 0.2;

rif_can_shoot = true;
rif_shoot_delay_max = 5;
rif_shoot_delay = 0;
rif_damage = 50;
rif_reloading = false;
rif_max_reload_time = 90;
rif_reload_time_left = rif_max_reload_time;
rif_accuracy = 0.1;

bullet_points = [];

draw_gun_and_bullets = function() {
    if !instance_exists(obj_player) or global.pause exit;
    
    if (array_length(bullet_points) > 0) {
        for (var i = 0; i < array_length(bullet_points); i++) {
        	var end_x = bullet_points[i].px; //yes this is relatively new so that's why this is the only thing in here i did relatively well
            var end_y = bullet_points[i].py;
            
            draw_line_colour(gun_start_x, gun_start_y, end_x, end_y, c_yellow, c_yellow);
        }
        bullet_points = [];
    }
    
    draw_set_colour(c_red);
    var weapon_to_draw = undefined;
    var weapon_rotation = point_direction(obj_player.x + 5, obj_player.y, mouse_x, mouse_y);
    var image_x_scale = 1;
    var image_y_scale = 1;
    
    if obj_player.image_xscale = -1{
        gun_x_distance_from_player = 8;
        image_x_scale = 1;
    }
    else{
        gun_x_distance_from_player = -8;
        image_x_scale = -1;
    }
    
    if weapon_rotation < 270{
        image_y_scale = -1;
    }
        
    if weapon_rotation < 90{
        image_y_scale = 1;
    }
        
    if weapon_type = 0 exit;
    
    if weapon_type = 1 weapon_to_draw = spr_rev;
        
    if weapon_type = 2 weapon_to_draw = spr_sho;
        
    if weapon_type = 3 weapon_to_draw = spr_rif;
        
    if weapon_type = 4 weapon_to_draw = spr_ham;
    
    if weapon_type != 0 and weapon_type != 4{
        draw_sprite_ext(weapon_to_draw, -1, gun_start_x, gun_start_y, 1, image_y_scale, weapon_rotation, c_white, 1);
    }
    
    if weapon_type = 4{
        draw_sprite_ext(weapon_to_draw, -1, gun_start_x, gun_start_y, image_x_scale, 1, 0, c_white, 1);
    }
}