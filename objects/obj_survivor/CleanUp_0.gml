if (squad != undefined) {
    if (tag == squad.leader_tag) {
        squad.leader = noone;
    }
}
if (!dead) {
	update_data_struct();
}

if (variable_instance_exists(id, "path") && path_exists(path)) {
    path_delete(path);
}