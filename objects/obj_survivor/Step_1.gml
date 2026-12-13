if (squad != undefined) {
    if (squad.leader == noone) {
        squad.leader = id;
        squad.leader_tag = tag;
    }
}
if (global.save_game) {
	update_data_struct();
}