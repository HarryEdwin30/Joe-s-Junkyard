function push_out_of_closed(){
    if (place_meeting(x, y, global.closed_obstacles)) {
        m_spd = 0;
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
                if (!place_meeting(dirs[d].tx, dirs[d].ty, global.closed_obstacles)) {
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