//someone help me
initialized = false;

have_spawns = false;
spawns = 0;

have_dspawns = false;
dspawns = false;

spawn_the_bois_REEEEE = function() {
    var min_x = x;
    var max_x = x + sprite_width;
    var min_y = y;
    var max_y = y + sprite_height;
    for (var i = 0; i < spawns; i++) {
        show_debug_message("REEE");
        while (true) {
        	var spawn_x = irandom_range(min_x, max_x);
            var spawn_y = irandom_range(min_y, max_y);
            if (!position_meeting(spawn_x, spawn_y, global.closed_obstacles)) {
                obj_survivor_master.summon_squad(spawn_x, spawn_y, teams.south, 1);
            	break;
            }
        }
    }
}