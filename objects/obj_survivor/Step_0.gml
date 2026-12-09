set_player_relations();

audio_emitter_position(emitter, x, y, 0);

health_check();

if pointer_x > x{
    image_xscale = -1;
}
else image_xscale = 1;

if (squad != undefined) {
    if (squad.leader == noone) {
        squad.leader = id;
        squad.leader_tag = tag;
    }
}

gui_check();

m_spd = base_spd;

weapon_check();
footstep_check();
sprint_check();
zombie_touchy_me_check();
obstacle_check();
if (can_move) {
	tick_move();
}
push_out_of_closed();
//work on interactions with player and other survivors