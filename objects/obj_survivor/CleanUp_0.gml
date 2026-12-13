if (squad != undefined) {
    if (dead) {
        if (team != teams.player) {
        	var morale_loss = irandom_range(10, 75);
            squad.morale -= morale_loss;
        }
    }
    if (id == squad.leader) {
        squad.leader = noone;
        squad.leader_tag = undefined;
    }
}
if (!dead) {
	update_data_struct();
}

if (variable_instance_exists(id, "path") && path_exists(path)) {
    path_delete(path);
}