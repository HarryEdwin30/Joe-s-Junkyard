despawn_check();

set_player_relations();

audio_emitter_position(emitter, x, y, 0);

alpha_check();
health_check();
morale_check();

if pointer_x > x{
    image_xscale = -1;
}
else image_xscale = 1;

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
//the logic for how to move around enemy humans needs to be done
//REREAEDEADED MEMEMEMEMEMEMMEMEME you added a switch in weapon check, that's where you'll switch squad states for handling enemies