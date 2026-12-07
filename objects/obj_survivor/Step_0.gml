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

draw_outline = false;
draw_name = false;
if (position_meeting(mouse_x, mouse_y, id)) {
    draw_name = true;
	var dist = point_distance(x, y, obj_player.x, obj_player.y);
    if (dist < 128) {
        if (!collision_line(x, y, obj_player.x, obj_player.y, global.closed_obstacles, true, true)) {
        	draw_outline = true;
            if (mouse_check_button_pressed(mb_right)) {
            	if (!global.menu) {
                	draw_gui = true;
                    global.menu = true;
                    obj_player.can_move = false;
                    can_move = false;
                    path_end();
                }
            }
        }
    }
}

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