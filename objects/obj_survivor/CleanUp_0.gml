if (squad != undefined) {
    var index = array_get_index(squad.members, tag);
    array_delete(squad.members, index, 1);
    if (tag == squad.leader_tag) {
        squad.leader = noone;
    	if (array_length(squad.members) > 0) {
        	squad.leader_tag = squad.members[0].tag;
        }
    }
}

update_data_struct();

if (variable_instance_exists(id, "path") && path_exists(path)) {
    path_delete(path);
}