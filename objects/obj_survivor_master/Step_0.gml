if (keyboard_check_pressed(ord("J"))) {
    summon_squad(mouse_x, mouse_y, teams.north, 4);
}
if (!summoned_squad) {
	if (instance_exists(obj_player)) {
    	summon_player_squad(obj_player.x, obj_player.y);
        summoned_squad = true;
    }
}