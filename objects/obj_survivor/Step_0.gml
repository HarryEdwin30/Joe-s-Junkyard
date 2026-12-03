if (squad != undefined) {
    if (squad.leader == noone) {
        if (tag == squad.leader_tag) {
        	squad.leader = id;
        }
    }
}

m_spd = base_spd;

weapon_check();
footstep_check();
sprint_check();
obstacle_check();
push_away(obj_human_parent, 1);
tick_move();
push_out_of_closed();