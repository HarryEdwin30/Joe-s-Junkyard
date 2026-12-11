function instance_nearest_visible(tx, ty, obj){
    var nearest = {
        dist: undefined,
        object: noone,
    };
    with (obj) {
        if (id == other.id) {
        	continue;
        }
        if (nearest.object == noone) {
            var vis = !collision_line(tx, ty, x, y, global.opaque_obstacles, true, true);
            if (vis) {
            	nearest.dist = point_distance(tx, ty, x, y);
                nearest.object = id;
            }
            continue;
        }
    	var dist = point_distance(tx, ty, x, y);
        if (dist < nearest.dist) {
            var vis = !collision_line(tx, ty, x, y, global.opaque_obstacles, true, true);
            if (vis) {
            	nearest.dist = dist;
                nearest.object = id;
            }
        }
    }
    return nearest.object;
}