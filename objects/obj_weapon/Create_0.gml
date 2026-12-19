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

rev_penetration = 0;
rev_can_shoot = true;
rev_damage = 75;
rev_reload_delay_left = 0;
rev_reloading = false;
rev_max_reload_time = 10;
rev_reload_time_left = rev_max_reload_time;

sho_can_shoot = true;
max_pellets = 8;
sho_shoot_delay_max = 60;
sho_shoot_delay = 0;
sho_reloading = false;
sho_max_reload_time = 15;
sho_reload_time_left = sho_max_reload_time;
sho_damage = 20; //(per pellet)
sho_reload_delay_left = 0;
sho_penetration = 3;
sho_accuracy = 0.2;

rif_penetration = 0;
rif_can_shoot = true;
rif_shoot_delay_max = 5;
rif_shoot_delay = 0;
rif_damage = 35;
rif_reloading = false;
rif_max_reload_time = 90;
rif_reload_time_left = rif_max_reload_time;
rif_accuracy = 0.1;

bullet_points = [];

draw_gun_and_bullets = function() {
    if !instance_exists(obj_player) or global.pause exit;
    
    if (array_length(bullet_points) > 0) {
        for (var i = 0; i < array_length(bullet_points); i++) {
        	var end_x = bullet_points[i].x; //yes this is relatively new so that's why this is the only thing in here i did relatively well
            var end_y = bullet_points[i].y;
            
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

shoot = function(px, py, damage, penetration){
    if (position_meeting(px, py, obj_player)) {
    	obj_player.hp = 0;
    }
    with (obj_survivor) {
    	if (squad != undefined) {
        	if (id == squad.leader) {
            	gunshot.interest = gunshot_max_interest;
                gunshot.x = obj_player.x;
                gunshot.y = obj_player.y;
            }
        }
    }
    if (instance_exists(obj_zombie_parent)) {
        obj_zombie_parent.target_x = obj_player.x;
        obj_zombie_parent.target_y = obj_player.y;
        obj_zombie_parent.chase_player = true;
        var max_interest = irandom_range(1200, 2000);
        obj_zombie_parent.interest = max_interest;
    }
    var tx = gun_start_x;
    var ty = gun_start_y;
    var bdir = point_direction(tx, ty, px, py);
    var dx = lengthdir_x(1, bdir);
    var dy = lengthdir_y(1, bdir);
    var bmax_dist = point_distance(tx, ty, px, py);
    var btdist = 0;
    var penetrations = 0;
    var penetrated = [];
    while (btdist < bmax_dist) {
        tx += dx;
        ty += dy;
        btdist += 1;
        if (position_meeting(tx, ty, obj_window)) {
            var window_to_shoot = instance_nearest(tx, ty, obj_window);
            if (!window_to_shoot.broken) {
                var wsound_to_play = choose(windowbreak1, windowbreak2, windowbreak3);
                audio_play_sound_at(wsound_to_play, window_to_shoot.x, window_to_shoot.y, 0, 160, 480, 1, false, 0);
                window_to_shoot.broken = true;
                if (window_to_shoot.boards) {
                window_to_shoot.image_index = 3;
                }
                else {
                    window_to_shoot.image_index = 2;
                    var index1 = array_get_index(global.closed_obstacles, window_to_shoot);
                    var index2 = array_get_index(global.breakable_obstacles, window_to_shoot);
                    array_delete(global.closed_obstacles, index1, 1);
                    array_delete(global.breakable_obstacles, index2, 1);
                }
            }
        }
        if (position_meeting(tx, ty, global.opaque_obstacles)) {
            break;
        }
        if (instance_exists(obj_zombie_parent)) {
            if (position_meeting(tx, ty, obj_zombie_parent)) {
                var bzombie = noone;
                bzombie = instance_position(tx, ty, obj_zombie_parent);
                if (bzombie != noone) {
                    if (!array_contains(penetrated, bzombie)) {
                        var sound_to_play = choose(bulletimpact1, bulletimpact2, bulletimpact3, bulletimpact4);
                        deal_damage(damage, sound_to_play, bzombie, bzombie.x, bzombie.y);
                        penetrations += 1;
                        if (penetrations >= penetration) {
                        	break;
                        }
                        array_push(penetrated, bzombie);
                    }
                }
            };
        }
        if (position_meeting(tx, ty, obj_survivor)) {
        	var human = instance_position(tx, ty, obj_survivor);
            if (human != noone) {
                if (!array_contains(penetrated, human)) {
                    var valid = true;
                    if (human.team == teams.player) {
                    	valid = false;
                    }
                    if (valid) {
                        human.base_player_relation = relations.hate;
                        if (human.team == teams.north || human.team == teams.south) {
                        	human.im_telling_my_friends = relations.hate;
                            human.can_you_point_to_where_he_touched_you();
                        }
                    	var sound_to_play = choose(bulletimpact1, bulletimpact2, bulletimpact3, bulletimpact4);
                        deal_damage(damage, sound_to_play, human, human.x, human.y);
                        penetrations += 1;
                        if (penetrations >= penetration) {
                            break;
                        }
                        array_push(penetrated, human);
                    }
                }
            }
        }
    }
    var bullet_pos = {x: tx, y: ty};
    array_push(bullet_points, bullet_pos);
}