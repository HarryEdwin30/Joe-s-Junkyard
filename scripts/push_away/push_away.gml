function push_away(target, push_speed) {
    if (place_meeting(x, y, target)) {
        with (target) {
            if (id != other.id){
                var dist = point_distance(x, y, other.x, other.y);
                var min_dist = 16;
                
                if (dist < min_dist && dist > 0){
                    var dir = point_direction(x, y, other.x, other.y);
                    var test_x = other.x + lengthdir_x(push_speed, dir);
                    var test_y = other.y + lengthdir_y(push_speed, dir);
                    if !place_meeting(test_x, test_y, global.closed_obstacles){
                        other.x += lengthdir_x(push_speed, dir);
                        other.y += lengthdir_y(push_speed, dir);
                    }
                }
            }
        }
    }
    /*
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
     * */
}