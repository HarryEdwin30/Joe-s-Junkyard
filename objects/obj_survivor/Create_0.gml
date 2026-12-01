sprite_index = sprite;

if (squad != undefined) {
    if (tag == squad.leader_tag) {
    	squad.leader = id;
        squad.state = squad_states.follow_leader;
    }
}

follow_leader = function() {
    var max_dist = 64;
    var leader_dist = point_distance(x, y, squad.leader.x, squad.leader.y);
    if (leader_dist > max_dist) {
        var target_x = squad.leader.x;
        var target_y = squad.leader.y;
        move_towards_point(target_x, target_y, 1);
    }
}