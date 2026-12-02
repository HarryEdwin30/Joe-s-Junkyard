sprite_index = sprite;
mask_index = sprite_index;

if (squad != undefined) {
    if (tag == squad.leader_tag) {
    	squad.leader = id;
    }
}

move_tick_delay_max = 15;
move_tick_delay = 0;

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
                deal_damage(10, sound_to_play, window, x, y);
            }
        }
    }
    if (target_door == noone) {
    	if (place_meeting(x, y, obj_door)) {
        	target_door = instance_nearest(x, y, obj_door);
            if (!target_door.open) {
            	door_open(target_door);
            }
        }
    } else {
        var dist = point_distance(x, y, target_door.cx, target_door.cy);
        var max_dist = 32;
        if (dist > max_dist) {
        	door_open(target_door);
            target_door = noone;
        }
    }
}

wander_delay_max = 0;
wander_delay = wander_delay_max;
wander_target_x = x;
wander_target_y = y;
wander = function() {
    if (wander_delay > 0) {
    	wander_delay -= 1;
    } else {
        var max_dist = 64;
        var delay_min = 60 / move_tick_delay_max;
        var delay_max = 180 / move_tick_delay_max;
        wander_delay_max = irandom_range(delay_min, delay_max);
        wander_delay = wander_delay_max;
        for (var i = 0; i < 100; i++) {
            var min_x = x - max_dist;
            var max_x = x + max_dist;
            var min_y = y - max_dist;
            var max_y = y + max_dist;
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
    var max_dist = 64;
    var leader_dist = point_distance(x, y, squad.leader.x, squad.leader.y);
    if (leader_dist > max_dist) {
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

tick_move = function() {
    if (move_tick_delay > 0) {
    	move_tick_delay -= 1;
    } else {
        sprint = false; //couldn't think of anywhere else to reset sprint
        move_tick_delay = move_tick_delay_max;
        var zombie_too_close = false;
        if (instance_exists(obj_zombie_parent)) {
        	var nearest_zombie = instance_nearest_visible(x, y, obj_zombie_parent);
            if (nearest_zombie != noone) {
                var z_dist = point_distance(x, y, nearest_zombie.x, nearest_zombie.y);
                var min_dist = 32;
                if (z_dist < min_dist) {
                	zombie_too_close = true;
                }
            }
        }
        if (zombie_too_close) {
        	flee();
        } else if (squad != undefined) {
            if (tag == squad.leader_tag) {
                wander();
            	flee();
            } else {
                switch (squad.state) {
                	case squad_states.idle:
                        break;
                    case squad_states.follow_leader:
                        follow_leader();
                        break;
                }
            }
        }
    }
}