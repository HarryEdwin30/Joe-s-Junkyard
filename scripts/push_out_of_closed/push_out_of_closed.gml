function push_out_of_closed(){
    var obstacles = global.closed_obstacles;
    if (place_meeting(x, y, obstacles)) {
        var commit = true;
        if (place_meeting(x, y, obj_window)) {
        	var window = instance_nearest(x, y, obj_window);
            if (!window.boards and window.broken) {
            	commit = false;
            }
        } else if (place_meeting(x, y, obj_door)) {
        	var door = instance_nearest(x, y, obj_door);
            if (door.open) {
            	commit = false;
            }
        } else if (place_meeting(x, y, obj_defense)) {
            var defense = instance_nearest(x, y, obj_defense);
            if (defense.broken) {
            	commit = false;
            }
        } else if (!position_meeting(x, y, obstacles)) { //this is to prevent getting stuck where walls turn
            commit = false;
        }
        if (commit) {
            path_end();
            var offset = 1;
            var dirs = [
                {dx: -offset, dy: 0, tx: x, ty: y},
                {dx: offset, dy: 0, tx: x, ty: y},
                {dx: 0, dy: -offset, tx: x, ty: y},
                {dx: 0, dy: offset, tx: x, ty: y},
            ];
            var found = false;
            for (var i = 0; i < 100; i++) {
                for (var d = 0; d < array_length(dirs); d++) {
                	dirs[d].tx += dirs[d].dx;
                    dirs[d].ty += dirs[d].dy;
                    if (!place_meeting(dirs[d].tx, dirs[d].ty, obstacles)) {
                        if (breaking_something) {
                        	x = dirs[d].tx - dirs[d].dx;
                            y = dirs[d].ty - dirs[d].dy;
                        } else {
                            x = dirs[d].tx;
                            y = dirs[d].ty;
                        }
                        found = true;
                        break;
                    }
                }
                if (found) {
                	break;
                }
            }
        }
    }
}