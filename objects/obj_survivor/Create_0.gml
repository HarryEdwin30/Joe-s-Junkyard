sprite_index = sprite;

if (squad != undefined) {
    if (tag == squad.leader_tag) {
    	squad.leader = id;
        squad.state = squad_states.follow_leader;
    }
}

//check several directions to and find the shortest one to take to get away from zombies

//make it so that if there is no good path it should just choose the best possible
flee = function() { //shit's getting fuckery. this is the most disgusting shit i've ever seen in my fucking life. i deserve to die for this
    if (!instance_exists(obj_zombie_parent)) {
    	return;
    }
    var nearest_zombie = instance_nearest(x, y, obj_zombie_parent);
    var zombie_dist = point_distance(x, y, nearest_zombie.x, nearest_zombie.y);
    var zombie_min_dist = 128;
    if (zombie_dist < 32) {
    	zombie_min_dist = 64;
    }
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
        for (var i = 0; i < 500; i++) {
            if (dir_count <= 0 || found) {
            	break;
            }
        	for (var d = 0; d < dir_count; d++) {
                dirs[d].tx += dirs[d].dx;
                dirs[d].ty += dirs[d].dy;
                var obstacles = [tilemap, obj_zombie_parent];
                if (position_meeting(dirs[d].tx, dirs[d].ty, obstacles)) {
                	array_delete(dirs, d, 1);
                    dir_count -= 1;
                    continue;
                } else {
                    var test_dist = point_distance(dirs[d].tx, dirs[d].ty, dirs[d].nearest.x, dirs[d].nearest.y);
                    if (test_dist > zombie_min_dist) {
                    	dirs[d].nearest = instance_nearest(dirs[d].tx, dirs[d].ty, obj_zombie_parent);
                        test_dist = point_distance(dirs[d].tx, dirs[d].ty, dirs[d].nearest.x, dirs[d].nearest.y);
                        if (test_dist > zombie_min_dist) { //found!!!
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
            if (!position_meeting(target_x, target_y, global.closed_obstacles)) {
            	iwillfindyouandiwillrapeyou(target_x, target_y, m_spd);
                break;
            }
        }
    }
}

move_tick_delay_max = 30;
move_tick_delay = 0;
tick_move = function() {
    if (squad != undefined) {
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