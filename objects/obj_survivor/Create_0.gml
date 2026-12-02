sprite_index = sprite;

if (squad != undefined) {
    if (tag == squad.leader_tag) {
    	squad.leader = id;
        squad.state = squad_states.follow_leader;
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

window_check = function() { //stole this from the old survivor
    if (place_meeting(x, y, obj_window)) {
        var window = instance_nearest(x, y, obj_window);
        if (!window.broken or window.boards) {
            var sound_to_play = choose(windowbang1, windowbang2);
            if (window.boards) {
            	sound_to_play = choose(boardbang1, boardbang2);
            }
            deal_damage(25, sound_to_play, window, x, y);
            push_out_of_closed();
        }
    }
}

target_door = noone;
door_check = function() {
    if (target_door == noone) {
    	if (place_meeting(x, y, obj_door)) {
        	target_door = instance_nearest(x, y, obj_door);
            if (!target_door.open) {
            	door_open(target_door);
            }
        }
    } else {
        
    }
}

flee = function() { //shit's getting fuckery. this is the most disgusting shit i've ever seen in my fucking life. i deserve to die for this
    if (!instance_exists(obj_zombie_parent)) {
    	return;
    }
    var nearest_zombie = instance_nearest_visible(x, y, obj_zombie_parent);
    if (nearest_zombie == noone) {
    	return;
    }
    var zombie_dist = point_distance(x, y, nearest_zombie.x, nearest_zombie.y);
    var zombie_min_dist = 128;
    if (zombie_dist < zombie_min_dist) {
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
        var found = false;
        var closed_dirs = [];
        for (var i = 0; i < 500; i++) {
            if (found) {
            	break;
            } else if (dir_count <= 0) {
                var best_index = 0;
                for (var j = 0; j < array_length(closed_dirs); j++) {
                	if (closed_dirs[j].dist > closed_dirs[best_index].dist) {
                    	best_index = j;
                    }
                }
                var tx = closed_dirs[best_index].tx;
                var ty = closed_dirs[best_index].ty;
                iwillfindyouandiwillrapeyou(tx, ty, m_spd);
            	break;
            }
        	for (var d = 0; d < dir_count; d++) {
                dirs[d].tx += dirs[d].dx;
                dirs[d].ty += dirs[d].dy;
                var obstacles = [tilemap, obj_zombie_parent];
                var kill_dir = false;
                if (position_meeting(dirs[d].tx, dirs[d].ty, obstacles)) {
                    kill_dir = true;
                } else if (position_meeting(dirs[d].tx, dirs[d].ty, obj_window)) {
                    var window = instance_position(dirs[d].tx, dirs[d].ty, obj_window);
                    if (window.boards) {
                    	kill_dir = true;
                    }
                }
                if (kill_dir) {
                	var end_x = dirs[d].tx - offset;
                    var end_y = dirs[d].ty - offset;
                    var closest = instance_nearest(dirs[d].tx, dirs[d].ty, obj_zombie_parent);
                    var dist = point_distance(end_x, end_y, closest.x, closest.y);
                    var closed_dir = {
                        tx: end_x,
                        ty: end_y,
                        dist: dist
                    }
                    array_push(closed_dirs, closed_dir);
                    array_delete(dirs, d, 1);
                    dir_count -= 1;
                    continue;
                } else {
                    var test_dist = point_distance(dirs[d].tx, dirs[d].ty, dirs[d].nearest.x, dirs[d].nearest.y);
                    if (test_dist > zombie_min_dist) {
                        dirs[d].nearest = instance_nearest_visible(dirs[d].tx, dirs[d].ty, obj_zombie_parent);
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

move_tick_delay_max = 15;
move_tick_delay = 0;
tick_move = function() {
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