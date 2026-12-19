if (team == teams.player) {
	squad = obj_player.squad;
}

alpha_check = function() {
    if instance_exists(obj_player){
        if !collision_line(x, y, obj_player.x, obj_player.y, global.opaque_obstacles, false, undefined) or global.see_all{
            image_alpha = 1;
        }
        else if image_alpha > 0{
            image_alpha -= 0.01;
        }
    }
}

base_player_relation = relations.neutral;
im_telling_my_friends = relations.neutral;
player_relation = base_player_relation;

can_you_point_to_where_he_touched_you = function() {
    switch (team) {
    	case teams.north:
            obj_survivor_master.north_relations += im_telling_my_friends;
            break;
        case teams.south:
            obj_survivor_master.south_relations += im_telling_my_friends;
            break;
    }
}

set_player_relations = function() {
    var relation = base_player_relation
    if (team == teams.north) {
    	relation += obj_survivor_master.north_relations;
    } else if (team == teams.south) {
    	relation += obj_survivor_master.south_relations;
    }
    player_relation = relation;
}

sprite_index = sprite;
mask_index = sprite_index;

emitter = audio_emitter_create();
audio_emitter_falloff(emitter, 150, 300, 1);

dead = false;

draw_gui = false;
draw_name = false;
draw_outline = false;
can_move = true;
gui_message = undefined;

gui_x = 240;
gui_y = 240;

if (squad != undefined) {
    if (tag == squad.leader_tag) {
    	squad.leader = id;
    }
}

despawn_check = function() {
    if (im_a_base_npc) {
    	return;
    }
    var dist = point_distance(x, y, obj_player.x, obj_player.y);
    var max_dist = 1200;
    if (dist > max_dist) {
    	instance_destroy();
    }
    
}

morale_check = function() {
    if (squad != undefined && squad != obj_player.squad) {
    	if (squad.morale < 0) {
        	squad.state = squad_states.holy_shit_fucking_run;
        }
    }
}

health_check = function() {
    if (hp <= 0) {
    	dead = true;
        instance_destroy();
    }
}

my_struct = { //just because a variable has "my" in it does not mean it was ai generated, children
    tag: tag,
    team: team,
    gender: gender,
    name: name,
    sprite: sprite,
    squad: undefined,
    base_hp: base_hp,
    hp: hp,
    base_spd: base_spd,
    base_stamina: base_stamina,
    owned_weapon: owned_weapon,
    accuracy: accuracy,
    def_aim_speed: def_aim_speed,
    team_relationship: team_relationship,
};

i_need_to_be_removed_from_the_survivors_list = false;
update_data_struct = function() {
    if (!i_need_to_be_removed_from_the_survivors_list) {
        my_struct = {
            tag: tag,
            team: team,
            gender: gender,
            name: name,
            sprite: sprite,
            squad: undefined,
            base_hp: base_hp,
            hp: hp,
            base_spd: base_spd,
            base_stamina: base_stamina,
            owned_weapon: owned_weapon,
            accuracy: accuracy,
            def_aim_speed: def_aim_speed,
            team_relationship: team_relationship,
        };
        array_push(obj_survivor_master.survivors[team], my_struct);
    }
}

remove_data_struct = function() {
    if (i_need_to_be_removed_from_the_survivors_list) {
        var my_team = obj_survivor_master.survivors[team];
    	var index = array_get_index(my_team, my_struct);
        array_delete(my_team, index, 1);
    }
}

move_tick_delay_max = 30;
move_tick_delay = 0;

weapon = weapons.none;

max_holster_cooldown = 300;
holster_cooldown = 0;

pointer_x = x;
pointer_y = y;

ham_charge_min = 30;
ham_charge_max = 60;
ham_charge = irandom_range(ham_charge_min, ham_charge_max);

ham_damage_min = 40;
ham_damage_max = 100;

bullet_points = [];

reload_sound = undefined;

rev_shoot_delay_max = 50;
rev_shoot_delay_min = 15;
rev_shoot_delay = 0;
rev_penetration = 0;

rev_accuracy = 30;

rev_max_total_bullets = infinity;
rev_max_bullets = 6;

rev_total_bullets = rev_max_total_bullets;
rev_bullets_left = rev_max_bullets;

rev_can_shoot = true;
rev_damage = 75;
rev_reload_delay_left = 0;
rev_reloading = false;
rev_max_reload_time = 10;
rev_reload_time_left = rev_max_reload_time;

sho_max_total_bullets = infinity;
sho_max_bullets = 8;

sho_total_bullets = sho_max_total_bullets;
sho_bullets_left = sho_max_bullets;

sho_can_shoot = true;
max_pellets = 8;
pellets_shot = 0;
sho_shoot_delay_max = 60;
sho_shoot_delay_min = 55;
sho_shoot_delay = 0;
sho_reloading = false;
sho_max_reload_time = 15;
sho_reload_time_left = sho_max_reload_time;
sho_damage = 20; //(per pellet)
sho_reload_delay_left = 0;
sho_penetration = 3;

rif_max_total_mags = infinity;
rif_max_bullets = 30;

rif_accuracy = 20;

fire_mode = 0; //0 = full auto, 1 = semi auto this is for rif only
rif_total_mags = rif_max_total_mags;
rif_bullets = rif_max_bullets;

rif_can_shoot = true;
rif_shoot_delay_max = 20;
rif_shoot_delay_min = 5;
rif_shoot_delay = 0;
rif_burst_delay = 0;
rif_damage = 35;
rif_reloading = false;
rif_max_reload_time = 90;
rif_reload_time_left = rif_max_reload_time;
rif_penetration = 0;

max_burst = irandom_range(2, 6);
burst = 0;

gun_x_distance_from_player = 8;
gun_y_distance_from_player = 3;

gun_start_x = x + gun_x_distance_from_player;
gun_start_y = y + gun_y_distance_from_player;

shoot = function(px, py, damage, penetration){
    if (instance_exists(obj_zombie_parent)) {
        obj_zombie_parent.target_x = x;
        obj_zombie_parent.target_y = y;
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
        if (position_meeting(tx, ty, obj_human_parent)) {
        	var human = instance_position(tx, ty, obj_human_parent);
            if (human != noone) {
                if (!array_contains(penetrated, human)) {
                    var valid = true;
                    if (human.tag == tag) {
                        valid = false;
                    } else if (human.tag == obj_player.tag) {
                        if (global.godmode) {
                        	valid = false;
                        } else if (team == teams.player) {
                            valid = false;
                        }
                    } else if (human.team == team) {
                        valid = false;
                    }
                    if (valid) {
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
bibi = 0;
function nearest_visible_human_enemy(){
    var nearest = {
        dist: undefined,
        object: noone,
    };
    with (obj_human_parent) {
        if (id == other.id) {
        	continue;
        }
        if (nearest.object == noone) {
            var vis = !collision_line(other.x, other.y, x, y, global.opaque_obstacles, true, true);
            if (vis) {
                if (object_index == obj_player) {
                    if (!global.invisible) {
                        if (other.player_relation < relations.dislike) {
                            if (instance_on_screen(other.id)) {
                                other.bibi += 1;
                                show_debug_message(other.bibi);
                            	nearest.dist = point_distance(other.x, other.y, x, y);
                                nearest.object = id;
                            }
                        }
                    }
                } else if (team != other.team) {
                    var i_fucking_hate_you_and_i_think_you_should_die_you_twat = true;
                    if (team == teams.player) {
                    	if (other.player_relation >= relations.dislike) {
                        	i_fucking_hate_you_and_i_think_you_should_die_you_twat = false;
                        }
                    }
                    if (other.team == teams.player) {
                    	if (player_relation >= relations.dislike) {
                        	i_fucking_hate_you_and_i_think_you_should_die_you_twat = false;
                        }
                    }
                    if (i_fucking_hate_you_and_i_think_you_should_die_you_twat) {
                    	nearest.dist = point_distance(other.x, other.y, x, y);
                        nearest.object = id;
                    }
                }
            }
            continue;
        }
    	var dist = point_distance(other.x, other.y, x, y);
        if (dist < nearest.dist) {
            var vis = !collision_line(other.x, other.y, x, y, global.opaque_obstacles, true, true);
            if (vis) {
                if (object_index == obj_player) {
                    if (!global.invisible) {
                        if (other.player_relation < relations.dislike) {
                            nearest.dist = point_distance(other.x, other.y, x, y);
                            nearest.object = id;
                        }
                    }
                } else if (team != other.team) {
                    var i_fucking_hate_you_and_i_think_you_should_die_you_twat = true;
                    if (team == teams.player) {
                    	if (other.player_relation >= relations.dislike) {
                        	i_fucking_hate_you_and_i_think_you_should_die_you_twat = false;
                        }
                    }
                    if (other.team == teams.player) {
                    	if (player_relation >= relations.dislike) {
                        	i_fucking_hate_you_and_i_think_you_should_die_you_twat = false;
                        }
                    }
                    if (i_fucking_hate_you_and_i_think_you_should_die_you_twat) {
                    	nearest.dist = point_distance(other.x, other.y, x, y);
                        nearest.object = id;
                    }
                }
            }
        }
    }
    return nearest.object;
}

get_a_target = function() {
    var closest = noone;
    var human = nearest_visible_human_enemy();
    var zombie = instance_nearest_visible(x, y, obj_zombie_parent);
    var hdist = infinity;
    var zdist = infinity;
    if (human != noone) {
    	hdist = point_distance(x, y, human.x, human.y);
    }
    if (zombie != noone) {
    	zdist = point_distance(x, y, zombie.x, zombie.y);
    }
    if (hdist < zdist) {
    	closest = human;
    } else if (zdist < hdist) {
    	closest = zombie;
    }
    return closest;
}

weapon_check = function() {
	if (rev_reloading) {
        if weapon != 1{
            rev_reloading = false;
        }
        if rev_total_bullets <= 0{
            rev_reloading = false;
        }
        rev_reload_time_left -= 1;
        if rev_reload_time_left <= 0{
            if rev_bullets_left = rev_max_bullets{
                rev_reload_delay_left = 2;
            }
            if rev_reload_delay_left = 1{
                rev_bullets_left += 1;
                rev_total_bullets -= 1;
                audio_play_sound_at(bulletinsert, x, y, 0, 160, 320, 1, false, 0);
            }
            if rev_reload_delay_left = 0{
                rev_reload_delay_left = 1;
            }
            rev_reload_time_left = rev_max_reload_time;
        }
        if rev_reload_delay_left = 2{
            rev_reload_delay_left = 0;
            audio_play_sound_at(rev_reload_end, x, y, 0, 160, 320, 1, false, 0);
            rev_reloading = false;
        }
    }
    if (rev_bullets_left <= 0 and !rev_reloading and rev_total_bullets > 0) {
        rev_reloading = true;
        audio_play_sound_at(rev_reload_start, x, y, 0, 160, 320, 1, false, 0);
    }
	if sho_reloading = true{
        if weapon != 2{
            sho_reloading = false;
        }
        if sho_total_bullets <= 0{
            sho_reloading = false;
        }
        sho_reload_time_left -= 1;
        if sho_reload_time_left <= 0{
            if sho_bullets_left = sho_max_bullets {
                sho_reload_delay_left = 2;
            }
            if sho_reload_delay_left = 1{
                sho_bullets_left += 1;
                sho_total_bullets -= 1;
                audio_play_sound_at(sho_shell_insert, x, y, 0, 160, 320, 1, false, 0);
            }
            if sho_reload_delay_left = 0{
                sho_reload_delay_left = 1;
            }
            sho_reload_time_left = sho_max_reload_time;
        }
        if sho_reload_delay_left = 2{
            sho_reload_delay_left = 0;
            audio_play_sound_at(sho_reload_end, x, y, 0, 160, 320, 1, false, 0);
            sho_reloading = false;
        }
    }
    if (sho_bullets_left <= 0 and !sho_reloading and sho_total_bullets > 0) {
        sho_reloading = true;
        audio_play_sound_at(sho_reload_start, x, y, 0, 160, 320, 1, false, 0);
    }
	if rif_reloading = true{
        if weapon != 3{
            rif_reloading = false;
            rif_reload_time_left = rif_max_reload_time;
            audio_stop_sound(reload_sound);
        }
        if rif_reload_time_left <= 0{
            rif_total_mags -= 1;
            rif_bullets = rif_max_bullets;
            rif_reloading = false;
            rif_reload_time_left = rif_max_reload_time;
        }
        rif_reload_time_left -= 1;
    }
    if (rif_bullets <= 0 and !rif_reloading and rif_total_mags > 0) {
        rif_reloading = true;
        reload_sound = audio_play_sound_on(emitter, rif_reload1, false, 0);
    }
    
    var target = get_a_target();
    var im_using_a_gun = true;
    if (squad == obj_player.squad) {
    	if (squad.attack == squad_attacks.melee_only) {
        	im_using_a_gun = false;
        }
    }
    if (target != noone) {
        var dist = point_distance(x, y, target.x, target.y);
        var pointer_dist = point_distance(target.x, target.y, pointer_x, pointer_y);
        var pointer_min_dist = 32;
        var dir = point_direction(x, y, target.x, target.y);
        var dx = x + lengthdir_x(dist, dir);
        var dy = y + lengthdir_y(dist, dir);
        
        var dist_left = point_distance(pointer_x, pointer_y, target.x, target.y);
        var pdist = (dist_left / dist) * 10;
        var aim_speed = def_aim_speed * pdist;
        
        //had to add these constraints otherwise shit would just start falling out of the butt, no warning
        var max_aim_speed = 50;
        var min_aim_speed = 5;
        
        if (aim_speed > max_aim_speed) {
            aim_speed = max_aim_speed;
        } else if (aim_speed < min_aim_speed) {
            aim_speed = min_aim_speed;
        }
        
        if (pointer_x < dx) {
            pointer_x += aim_speed;
        }
        else if (pointer_x > dx) {
            pointer_x -= aim_speed;
        }
        if (pointer_y < dy) {
            pointer_y += aim_speed;
        }
        else if (pointer_y > dy) {
            pointer_y -= aim_speed;
        }
        if (im_using_a_gun) {
            if (target.object_index == obj_human_parent) {
            	gunshot.interest = 0;
            }
            if (weapon != owned_weapon) {
            	weapon = owned_weapon;
                var sound = undefined;
                switch (owned_weapon) {
                    case weapons.revolver:
                        sound = revolverdraw;
                        break;
                    case weapons.shotgun:
                        sound = sho_draw;
                        break;
                    case weapons.rifle:
                        sound = rifledraw;
                        break;
                }
                audio_play_sound_at(sound, x, y, 0, 100, 200, 1, false, 0);
            }
            holster_cooldown = max_holster_cooldown;
            var dr = 400;
            if (dist < dr) {
                if (!collision_line(x, y, target.x, target.y, global.opaque_obstacles, false, true)) {
                    sprint = true;
                    switch (weapon) {
                    	case weapons.revolver:
                            if (rev_shoot_delay > 0) {
                                rev_shoot_delay -= 1;
                            }
                            else {
                                rev_shoot_delay = irandom_range(rev_shoot_delay_min, rev_shoot_delay_max);
                                if (rev_bullets_left > 0 and !rev_reloading and pointer_dist < pointer_min_dist) {
                                    audio_play_sound_at(rev_gunshot1, x, y, 0, 160, 1000, 1, false, 90);
                                    var d = rev_accuracy;
                                    var end_x_min = pointer_x - (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                    var end_y_min = pointer_y - (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                    var end_x_max = pointer_x + (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                    var end_y_max = pointer_y + (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                    var point_x = irandom_range(end_x_min, end_x_max);
                                    var point_y = irandom_range(end_y_min, end_y_max);
                                    shoot(point_x, point_y, rev_damage, rev_penetration);
                                    rev_bullets_left -= 1;
                                }
                            }
                            break;
                        case weapons.shotgun:
                            if (sho_shoot_delay > 0) {
                                sho_shoot_delay -= 1;
                            }
                            else {
                                sho_shoot_delay = irandom_range(sho_shoot_delay_min, sho_shoot_delay_max);
                                if (sho_bullets_left > 0 and !sho_reloading and pointer_dist < pointer_min_dist) {
                                    var sound_to_play = choose(bulletimpact1, bulletimpact2, bulletimpact3, bulletimpact4);
                                    sho_bullets_left -= 1;
                                    audio_play_sound_at(sho_shot, x, y, 0, 160, 1000, 1, false, 90);
                                    var zone_size = point_distance(x, y, pointer_x, pointer_y) * 0.1;
                                    for (var p = 0; p < max_pellets; p++) {
                                        var point_x = irandom_range(pointer_x - zone_size, pointer_x + zone_size);
                                        var point_y = irandom_range(pointer_y - zone_size, pointer_y + zone_size);
                                        shoot(point_x, point_y, sho_damage, sho_penetration)
                                    }
                                }
                            }
                            break;
                        case weapons.rifle:
                            if (point_distance(x, y, target.x, target.y) < 250) {
                                fire_mode = 0;
                            }
                            else {
                                fire_mode = 1;
                            }
                            if (rif_shoot_delay > 0) {
                                rif_shoot_delay -= 1;
                            }
                            else {
                                if (fire_mode = 0) {
                                    if (rif_burst_delay > 0) {
                                        rif_burst_delay -= 1;
                                    }
                                    else {
                                        var rif_burst_delay_max = 5;
                                        rif_burst_delay = rif_burst_delay_max;
                                        if (burst < max_burst and rif_bullets > 0 and !rif_reloading and pointer_dist < pointer_min_dist) {
                                            audio_play_sound_at(rif_gunshot1, x, y, 0, 160, 1000, 1, false, 90);
                                            rif_bullets -= 1;
                                            var d = rif_accuracy;
                                            var end_x_min = pointer_x - (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                            var end_y_min = pointer_y - (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                            var end_x_max = pointer_x + (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                            var end_y_max = pointer_y + (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                            var point_x = irandom_range(end_x_min, end_x_max);
                                            var point_y = irandom_range(end_y_min, end_y_max);
                                            shoot(point_x, point_y, rif_damage, rif_penetration);
                                        }
                                        else {
                                            rif_shoot_delay = irandom_range(rif_shoot_delay_min, rif_shoot_delay_max);
                                            burst = 0;
                                            max_burst = irandom_range(2, 6);
                                        }
                                    }
                                }
                                else {
                                    burst = 0;
                                    rif_shoot_delay = irandom_range(rif_shoot_delay_min, rif_shoot_delay_max);
                                    if (rif_bullets > 0 and !rif_reloading and pointer_dist < pointer_min_dist) {
                                        audio_play_sound_at(rif_gunshot1, x, y, 0, 160, 1000, 1, false, 90);
                                        var d = rif_accuracy;
                                        var end_x_min = pointer_x - (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                        var end_y_min = pointer_y - (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                        var end_x_max = pointer_x + (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                        var end_y_max = pointer_y + (accuracy * point_distance(x, y, pointer_x, pointer_y) / d);
                                        var point_x = irandom_range(end_x_min, end_x_max);
                                        var point_y = irandom_range(end_y_min, end_y_max);
                                        shoot(point_x, point_y, rif_damage, rif_penetration);
                                        rif_bullets -= 1;
                                    }
                                }
                            }
                            break;
                    }
                }
            }
        } else {
            if (weapon != weapons.melee) {
            	weapon = weapons.melee;
                var sound = ham_draw;
                audio_play_sound_at(sound, x, y, 0, 100, 200, 1, false, 0);
            }
            if (dist < 70) {
            	if (ham_charge > 0) {
                	ham_charge -= 1;
                } else {
                	ham_charge = irandom_range(ham_charge_min, ham_charge_max);
                    var damage = irandom_range(ham_damage_min, ham_damage_max);
                    var sound_to_play = choose(bulletimpact1, bulletimpact2, bulletimpact3, bulletimpact4);
                    deal_damage(damage, sound_to_play, target, target.x, target.y);
                    audio_play_sound_at(ham_hit, x, y, 0, 100, 200, 1, false, 0);
                }
            } else {
            	ham_charge = irandom_range(ham_charge_min, ham_charge_max);
            }
        }
    } else {
        rev_shoot_delay = irandom_range(rev_shoot_delay_min, rev_shoot_delay_max);
        //sho_shoot_delay = irandom_range(sho_shoot_delay_min, sho_shoot_delay_max);
        rif_shoot_delay = irandom_range(rif_shoot_delay_min, rif_shoot_delay_max);
        switch (owned_weapon) {
        	case weapons.revolver:
                if (rev_bullets_left < rev_max_bullets) {
                	rev_reloading = true;
                }
                break;
            case weapons.shotgun:
                if (sho_bullets_left < sho_max_bullets) {
                	sho_reloading = true;
                }
                break;
        }
        if (holster_cooldown > 0) {
        	holster_cooldown -= 1;
        } else if (weapon != weapons.none) {
            weapon = weapons.none;
            audio_play_sound_at(holster, x, y, 0, 100, 200, 1, false, 0);
        }
    }
}

m_spd = base_spd;
sprint = false;
stamina = base_stamina;
dstamina = 0.2;
sprint_check = function() {
    if (sprint) {
    	if (stamina > 0) {
        	stamina -= dstamina;
            m_spd *= 2;
        } else {
            stamina = 0;
            sprint = false;
        }
    } else {
        if (stamina < base_stamina) {
        	stamina += dstamina;
            if (stamina > base_stamina) {
            	stamina = base_stamina;
            }
        }
    }
}

zombie_touchy_me_check = function() {
    if (place_meeting(x, y, obj_zombie_parent)) {
    	m_spd /= 2;
        path_end();
    }
}

max_pixels_to_travel = 50;
pixels_traveled = max_pixels_to_travel;
last_x = x;
last_y = y;
footstep_check = function() {
    var dist = point_distance(x, y, last_x, last_y);
    pixels_traveled -= dist;
    last_x = x;
    last_y = y;
    if (pixels_traveled <= 0) {
    	pixels_traveled = max_pixels_to_travel;
        footstep_at();
    }
}

breaking_something = false;
break_delay_max = 0;
break_delay = break_delay_max;
target_door = noone;
obstacle_check = function() {
    breaking_something = false;
    if (place_meeting(x, y, obj_window)) {
        m_spd /= 2;
        var window = instance_nearest(x, y, obj_window);
        if (!window.broken or window.boards) {
            breaking_something = true;
            push_out_of_closed();
            if (break_delay > 0) {
            	break_delay -= 1;
            } else {
                var delay_min = 10;
                var delay_max = 30;
                break_delay_max = irandom_range(delay_min, delay_max);
                break_delay = break_delay_max;
                var sound_to_play = choose(windowbang1, windowbang2);
                if (window.boards) {
                	sound_to_play = choose(boardbang1, boardbang2);
                }
                deal_damage(30, sound_to_play, window, x, y);
            }
        }
    }
    if (place_meeting(x, y, obj_door)) {
    	var door = instance_nearest(x, y, obj_door);
        if (!door.open) {
        	door_open(door);
        }
        if (target_door == noone) {
            target_door = door;
        }
    }
    if (target_door != noone) {
        var dist = point_distance(x, y, target_door.cx, target_door.cy);
        var max_dist = 32;
        if (dist > max_dist) {
            if (target_door.open) {
            	door_open(target_door);
            }
            target_door = noone;
        }
    }
}

im_a_base_npc = false;
base_area = noone;
get_base_area = function() {
    if (position_meeting(x, y, obj_south_base_area) || position_meeting(x, y, obj_north_base_area)) { //needs to be or north base area
    	im_a_base_npc = true;
        switch (team) {
            case teams.north:
                base_area = instance_nearest(x, y, obj_north_base_area);
                break;
        	case teams.south:
                base_area = instance_nearest(x, y, obj_south_base_area);
                break;
            case teams.none:
                im_a_base_npc = false;
                break;
        }
    }
}
get_base_area();
wander_delay_max = 0;
wander_delay = wander_delay_max;
wander_target_x = x;
wander_target_y = y;
wander = function() {
    if (wander_delay > 0) {
    	wander_delay -= 1;
    } else {
        var max_dist = 128;
        var delay_min = 60 / move_tick_delay_max;
        var delay_max = 180 / move_tick_delay_max;
        wander_delay_max = irandom_range(delay_min, delay_max);
        wander_delay = wander_delay_max;
        for (var i = 0; i < 100; i++) {
            var min_x = x - max_dist;
            var max_x = x + max_dist;
            var min_y = y - max_dist;
            var max_y = y + max_dist;
            if (im_a_base_npc) {
            	min_x = base_area.x;
                max_x = base_area.x + base_area.sprite_width;
                min_y = base_area.y;
                max_y = base_area.y + base_area.sprite_height;
            }
        	var target_x = irandom_range(min_x, max_x);
            var target_y = irandom_range(min_y, max_y);
            if (point_in_rectangle(target_x, target_y, 0, 0, room_width, room_height)) { //idk bro just in case
                if (!position_meeting(target_x, target_y, global.closed_obstacles)) {
                    wander_target_x = target_x;
                    wander_target_y = target_y;
                    break;
                }
            }
        }
    }
    iwillfindyouandiwillrapeyou(wander_target_x, wander_target_y, m_spd);
}

find_nearest_zombie = function(tx, ty) {
    var nearest = instance_nearest(tx, ty, obj_zombie_parent);
    var nearest_dist = point_distance(tx, ty, nearest.x, nearest.y);
    var nearest_vis = instance_nearest_visible(tx, ty, obj_zombie_parent);
    var min_dist = 64;
    if (nearest_dist < min_dist) {
    	return nearest;
    }
    return nearest_vis;
}
flee = function() {
    if (!instance_exists(obj_zombie_parent)) {
    	return;
    }
    var nearest_zombie = find_nearest_zombie(x, y);
    if (nearest_zombie == noone) {
    	return;
    }
    var zombie_dist = point_distance(x, y, nearest_zombie.x, nearest_zombie.y);
    var zombie_min_dist = 256;
    if (squad == obj_player.squad) {
    	if (squad.attack == squad_attacks.melee_only) {
            var zombie_count = 0;
            var zombie_min_number = 3;
            var too_many = false;
            with (obj_zombie_parent) {
            	if (point_distance(x, y, other.x, other.y) < 200) {
                	zombie_count += 1;
                }
                if (zombie_count > 3) {
                    too_many = true;
                	break;
                }
            }
            if (too_many) {
            	zombie_min_dist = 256;
            } else {
                zombie_min_dist = 60;
            }
        }
    }
    if (zombie_dist < zombie_min_dist) {
        sprint = true;
        var offset = 1;
        var dirs = [
            {dx: -offset, dy: 0, tx: x, ty: y, nearest: nearest_zombie},
            {dx: offset, dy: 0, tx: x, ty: y, nearest: nearest_zombie},
            {dx: 0, dy: -offset, tx: x, ty: y, nearest: nearest_zombie},
            {dx: 0, dy: offset, tx: x, ty: y, nearest: nearest_zombie},
            {dx: -offset, dy: offset, tx: x, ty: y, nearest: nearest_zombie},
            {dx: offset, dy: -offset, tx: x, ty: y, nearest: nearest_zombie},
            {dx: -offset, dy: -offset, tx: x, ty: y, nearest: nearest_zombie},
            {dx: offset, dy: offset, tx: x, ty: y, nearest: nearest_zombie},
        ];
        var dir_count = array_length(dirs);
        var tilemap = layer_tilemap_get_id("obstacles");
        var obstacles = [tilemap, obj_zombie_parent];
        var found = false;
        var closed_dirs = [];
        for (var i = 0; i < 500; i++) {
            if (found) {
            	break;
            } else if (dir_count <= 0) {
                var closed_dirs_length = array_length(closed_dirs);
                if (closed_dirs_length > 0) {
                    var best_index = 0;
                    for (var j = 0; j < closed_dirs_length; j++) {
                    	if (closed_dirs[j].dist > closed_dirs[best_index].dist) {
                        	best_index = j;
                        }
                    }
                    var tx = closed_dirs[best_index].tx;
                    var ty = closed_dirs[best_index].ty;
                    iwillfindyouandiwillrapeyou(tx, ty, m_spd);
                }
            	break;
            }
        	for (var d = 0; d < dir_count; d++) {
                dirs[d].tx += dirs[d].dx;
                dirs[d].ty += dirs[d].dy;
                var kill_dir = false;
                if (place_meeting(dirs[d].tx, dirs[d].ty, obstacles)) {
                    kill_dir = true;
                } else if (place_meeting(dirs[d].tx, dirs[d].ty, obj_window)) {
                    var window = instance_place(dirs[d].tx, dirs[d].ty, obj_window);
                    if (window.boards) {
                    	kill_dir = true;
                    }
                } else if (place_meeting(dirs[d].tx, dirs[d].ty, obj_defense)) {
                    var defense = instance_place(dirs[d].tx, dirs[d].ty, obj_defense);
                    if (!obj_defense.broken) {
                    	kill_dir = true;
                    }
                }
                if (kill_dir) {
                    var end_x = dirs[d].tx - dirs[d].dx;
                    var end_y = dirs[d].ty - dirs[d].dx;
                    if (!place_meeting(end_x, end_y, obj_zombie_parent)) {
                        while (place_meeting(end_x, end_y, tilemap)) {
                        	end_x -= dirs[d].dx;
                            end_y -= dirs[d].dy;
                        }
                        var closest = find_nearest_zombie(end_x, end_y);
                        var dist;
                        if (closest == noone) {
                        	dist = infinity;
                        } else {
                            dist = point_distance(end_x, end_y, closest.x, closest.y);
                        }
                        var closed_dir = {
                            tx: end_x,
                            ty: end_y,
                            dist: dist
                        }
                        array_push(closed_dirs, closed_dir);
                    }
                    array_delete(dirs, d, 1);
                    dir_count -= 1;
                    continue;
                } else {
                    var test_dist = point_distance(dirs[d].tx, dirs[d].ty, dirs[d].nearest.x, dirs[d].nearest.y);
                    if (test_dist > zombie_min_dist) {
                        dirs[d].nearest = find_nearest_zombie(dirs[d].tx, dirs[d].ty);
                        if (dirs[d].nearest != noone) {
                            test_dist = point_distance(dirs[d].tx, dirs[d].ty, dirs[d].nearest.x, dirs[d].nearest.y);
                            if (test_dist > zombie_min_dist) {
                                iwillfindyouandiwillrapeyou(dirs[d].tx, dirs[d].ty, m_spd);
                                found = true;
                                break;
                            }
                        } else {
                            iwillfindyouandiwillrapeyou(dirs[d].tx, dirs[d].ty, m_spd);
                            found = true;
                            break;
                        }
                    }
                }
            }
        }
    }
}

follow_leader = function() {
    var max_dist = 80;
    if (instance_exists(squad.leader)) {
        var leader_dist = point_distance(x, y, squad.leader.x, squad.leader.y);
        if (leader_dist > max_dist) {
            if (leader_dist > 128) {
            	sprint = true;
            }
            for (var i = 0; i < 1000; i++) {
                var min_x = squad.leader.x - max_dist;
                var max_x = squad.leader.x + max_dist;
                var min_y = squad.leader.y - max_dist;
                var max_y = squad.leader.y + max_dist;
            	var target_x = irandom_range(min_x, max_x);
                var target_y = irandom_range(min_y, max_y);
                if (!collision_line(target_x, target_y, squad.leader.x, squad.leader.y, global.closed_obstacles, true, true)) {
                    if (!position_meeting(target_x, target_y, global.closed_obstacles)) {
                    	iwillfindyouandiwillrapeyou(target_x, target_y, m_spd);
                        break;
                    }
                }
            }
        }
    }
}

AHHH_HELPPP_HEEELLPP_why_are_you_running_why_are_you_running = function() {
    if (!(instance_exists(obj_north_fleepoint) || instance_exists(obj_south_fleepoint))) {
    	return;
    }
    var max_dist = 800;
    var dist = point_distance(x, y, obj_player.x, obj_player.y);
    var flee_x;
    var flee_y;
    switch (team) {
        case teams.north:
            flee_x = obj_north_fleepoint.x;
            flee_y = obj_north_fleepoint.y;
            break;
        case teams.south:
            flee_x = obj_south_fleepoint.x;
            flee_y = obj_south_fleepoint.y;
            break;
    }
    if (flee_x != undefined && flee_y != undefined) {
        var dist_from_base = point_distance(x, y, flee_x, flee_y);
        if (dist_from_base < 32) {
            get_base_area();
        }
        if (dist < max_dist) {
            stamina = base_stamina;
            sprint = true;
        	iwillfindyouandiwillrapeyou(flee_x, flee_y, m_spd);
        } else {
            instance_destroy();
        }
    }
}

gunshot_max_interest = 300 / move_tick_delay_max;
//gave gunshot starting values so that they will go towards the player on spawn
gunshot = {
    x: obj_player.x,
    y: obj_player.y,
    interest: gunshot_max_interest
}
check_gunshot = function() {
    if (squad != undefined) {
    	if (id != squad.leader) {
        	return;
        }
        if (gunshot.interest > 0) {
        	squad.state = squad_states.investigate_gunshot;
        }
    }
}
investigate_gunshot = function() {
    var dist = point_distance(x, y, gunshot.x, gunshot.y);
    var min_dist = 128;
    if (dist < min_dist && !collision_line(x, y, gunshot.x, gunshot.y, global.closed_obstacles, false, true)) {
        gunshot.interest -= 1;
    } else {
        iwillfindyouandiwillrapeyou(gunshot.x, gunshot.y, m_spd);
    }
}

tick_move = function() {
    if (move_tick_delay > 0) {
    	move_tick_delay -= 1;
    } else {
        push_away(obj_human_parent, 6);
        sprint = false; //couldn't think of anywhere else to reset sprint
        move_tick_delay = move_tick_delay_max;
        var zombie_too_close = false;
        if (instance_exists(obj_zombie_parent)) {
        	var nearest_zombie = instance_nearest_visible(x, y, obj_zombie_parent);
            if (nearest_zombie != noone) {
                var z_dist = point_distance(x, y, nearest_zombie.x, nearest_zombie.y);
                var min_dist = 128;
                if (z_dist < min_dist) {
                	zombie_too_close = true;
                }
            }
        }
        if (zombie_too_close) {
        	flee();
        } else if (squad != undefined) {
            if (im_a_base_npc) {
            	wander();
            } else if (id == squad.leader) {
                switch (squad.state) {
                	default:
                        wander();
                        break;
                    case squad_states.hold:
                        break;
                    case squad_states.wander:
                        wander();
                        break;
                    case squad_states.holy_shit_fucking_run:
                        AHHH_HELPPP_HEEELLPP_why_are_you_running_why_are_you_running();
                        break;
                    case squad_states.investigate_gunshot:
                        investigate_gunshot();
                        break;
                }
            	flee();
            } else {
                switch (squad.state) {
                    default:
                        follow_leader();
                        break;
                	case squad_states.hold:
                        follow_leader();
                        break;
                    case squad_states.wander:
                        follow_leader();
                        break;
                    case squad_states.holy_shit_fucking_run:
                        AHHH_HELPPP_HEEELLPP_why_are_you_running_why_are_you_running();
                        break;
                }
            }
        } else {
            wander();
            flee();
        }
    }
}

switch_to_player_team = function() { //because of the way i structured this whole thing this is a lot stupider than it should be
    if (squad != obj_player.squad) {
        squad = obj_player.squad;
        team = teams.player;
    }
}

initiate_switch_team_to_homeless_crackhead_bum_protocol = function() {
    squad = undefined;
    team = teams.none;
}

gui_check = function() {
    draw_outline = false;
    draw_name = false;
    if (position_meeting(mouse_x, mouse_y, id)) {
        if (!collision_line(x, y, obj_player.x, obj_player.y, global.closed_obstacles, true, true)) {
            draw_name = true;
        	var dist = point_distance(x, y, obj_player.x, obj_player.y);
            if (dist < 128) {
                if (player_relation >= relations.dislike) {
                    draw_outline = true;
                    if (mouse_check_button_pressed(mb_right)) {
                        if (!global.menu) {
                            draw_gui = true;
                            global.menu = true;
                            obj_player.can_move = false;
                            can_move = false;
                            path_end();
                        }
                    }
                }
            }
        }
    }
}