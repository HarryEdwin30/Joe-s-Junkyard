function instance_on_screen(instance) {
    if (instance_exists(instance)) {
        var width = 640;
        var height = 480;
        var x1 = obj_player.x - (width / 2);
        var y1 = obj_player.y - (height / 2);
        var x2 = obj_player.x + (width / 2);
        var y2 = obj_player.y + (height / 2);
        return point_in_rectangle(instance.x, instance.y, x1, y1, x2, y2);
    }
    return false;
}