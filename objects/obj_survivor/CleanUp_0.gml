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

var survivor = {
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
    weapon: weapon,
    accuracy: accuracy,
    def_aim_speed: def_aim_speed,
};

array_push(obj_survivor_master.survivors[team], survivor);

if (variable_instance_exists(id, "path") && path_exists(path)) {
    path_delete(path);
}