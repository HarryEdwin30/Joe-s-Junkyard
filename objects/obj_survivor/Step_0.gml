if (move_tick_delay > 0) {
	move_tick_delay -= 1;
} else {
    tick_move();
    move_tick_delay = move_tick_delay_max;
}

footstep_check();
window_check();
door_check();