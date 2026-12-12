spawn_delay = 0;
max_zombies = 125;
enabled = true;

teams_available = [
    {team: teams.none, spawns: 2},
    {team: teams.north, spawns: 1},
    {team: teams.south, spawns: 1},
]

spawn_human = function() {
    if (array_length(teams_available) <= 0) {
    	return;
    }
    if (chance(0.05)) {
        show_debug_message("la gyatttatat");
        var team_index = irandom_range(0, array_length(teams_available) - 1);
        var team_object = teams_available[team_index];
    	var team = team_object.team;
        var spawn = {x: 0, y: 0};
        var dist = 500;
        var min_x = obj_player.x - dist;
        var max_x = obj_player.x + dist;
        var min_y = obj_player.y - dist;
        var max_y = obj_player.y + dist;
        var sides = ["l", "r", "t", "b"];
        for (var i = 0; i < 3; i++) {
            var index = irandom_range(0, array_length(sides) - 1);
            var side = sides[index];
            switch (side) {
            	case "l":
                    spawn.x = min_x;
                    spawn.y = irandom_range(min_y, max_y);
                    break;
                case "r":
                    spawn.x = max_x;
                    spawn.y = irandom_range(min_y, max_y);
                    break;
                case "t":
                    spawn.x = irandom_range(min_x, max_x);
                    spawn.y = min_y;
                    break;
                case "b":
                    spawn.x = irandom_range(min_x, max_x);
                    spawn.y = max_y;
                    break;
            }
            if (!position_meeting(spawn.x, spawn.y, global.closed_obstacles) and point_in_rectangle(spawn.x, spawn.y, 0, 0, room_width, room_height)) {
                obj_survivor_master.summon_squad(spawn.x, spawn.y, team, 4);
                team_object.spawns -= 1;
                if (team_object.spawns <= 0) {
                	array_delete(teams_available, team_index, 1);
                }
                break;
            }
            array_delete(sides, index, 1);
        }
    }
}

spawn_zombie = function(type) {
    var spawn = {x: 0, y: 0};
    var dist = 500;
    var min_x = obj_player.x - dist;
    var max_x = obj_player.x + dist;
    var min_y = obj_player.y - dist;
    var max_y = obj_player.y + dist;
    var sides = ["l", "r", "t", "b"];
    for (var i = 0; i < 3; i++) {
        var index = irandom_range(0, array_length(sides) - 1);
        var side = sides[index];
        switch (side) {
        	case "l":
                spawn.x = min_x;
                spawn.y = irandom_range(min_y, max_y);
                break;
            case "r":
                spawn.x = max_x;
                spawn.y = irandom_range(min_y, max_y);
                break;
            case "t":
                spawn.x = irandom_range(min_x, max_x);
                spawn.y = min_y;
                break;
            case "b":
                spawn.x = irandom_range(min_x, max_x);
                spawn.y = max_y;
                break;
        }
        if (!position_meeting(spawn.x, spawn.y, global.closed_obstacles) and point_in_rectangle(spawn.x, spawn.y, 0, 0, room_width, room_height)) {
        	var ml = layer_get_id("mainlayer");
            instance_create_layer(spawn.x, spawn.y, ml, type);
            break;
        }
        array_delete(sides, index, 1);
    }
}