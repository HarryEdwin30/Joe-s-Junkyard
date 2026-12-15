if (global.pause) {
    path_end();
	exit;
}
if (im_a_base_npc) {
	if (point_distance(x, y, obj_player.x, obj_player.y) > 1000) {
        path_end();
    	exit;
    }
}

if (i_need_to_be_removed_from_the_survivors_list) {
	remove_data_struct();
    /* so this shit is really dumb
     * i realized when i quit the game and came back, my squad wouldn't spawn in
     * and it's because when the game saves, it doesn't save your squadmates because they don't currently exist inside
     * survivors of obj_survivor master, since they are spawned in.
     * so i made it so when the game saves it sends their struct back to surivors and then quickly remove it.
     * 
     * this is romantic era programming.
     * */
}

despawn_check();

set_player_relations();

audio_emitter_position(emitter, x, y, 0);

alpha_check();
health_check();

if pointer_x > x{
    image_xscale = -1;
}
else image_xscale = 1;

gui_check();

m_spd = base_spd;

if (squad != undefined) {
    squad.state = squad_states.wander;
	check_gunshot();
    morale_check();
}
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
//make so when they touch the zone they just forever wander in there