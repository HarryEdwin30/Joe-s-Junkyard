function push_away(target) {
    if (place_meeting(x, y, target)) {
        var offset = 1;
        var dirs = [
            {dx: -offset, dy: 0, tx: x, ty: y},
            {dx: offset, dy: 0, tx: x, ty: y},
            {dx: 0, dy: -offset, tx: x, ty: y},
            {dx: 0, dy: offset, tx: x, ty: y},
            {dx: -offset, dy: offset, tx: x, ty: y},
            {dx: offset, dy: -offset, tx: x, ty: y},
            {dx: -offset, dy: -offset, tx: x, ty: y},
            {dx: offset, dy: offset, tx: x, ty: y},
        ];
        var found = false;
        for (var i = 0; i < 100; i++) {
            for (var d = 0; d < array_length(dirs); d++) {
                dirs[d].tx += dirs[d].dx;
                dirs[d].ty += dirs[d].dy;
                if (!place_meeting(dirs[d].tx, dirs[d].ty, target)) {
                    if (!place_meeting(dirs[d].tx, dirs[d].ty, global.closed_obstacles)) {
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