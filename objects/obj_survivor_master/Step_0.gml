if (keyboard_check_pressed(ord("5"))) {
    summon_squad(mouse_x, mouse_y, teams.none, 4);
}
if (keyboard_check_pressed(ord("6"))) {
    summon_squad(mouse_x, mouse_y, teams.north, 4);
}
if (keyboard_check_pressed(ord("7"))) {
    summon_squad(mouse_x, mouse_y, teams.south, 4);
}
if (!summoned_squad) {
	if (instance_exists(obj_player)) {
    	summon_player_squad(obj_player.x, obj_player.y);
        summoned_squad = true;
    }
}