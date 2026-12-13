draw_self();

if (array_length(bullet_points) > 0) {
    for (var i = 0; i < array_length(bullet_points); i++) {
    	var end_x = bullet_points[i].x;
        var end_y = bullet_points[i].y;
        
        draw_line_colour(gun_start_x, gun_start_y, end_x, end_y, c_yellow, c_yellow);
    }
    bullet_points = [];
}
var weapon_to_draw = undefined;
var weapon_rotation = point_direction(x + 5, y, pointer_x, pointer_y);
var image_x_scale = 1;
var image_y_scale = 1;

if image_xscale = -1{
    gun_x_distance_from_player = 8;
    image_x_scale = 1;
}
else{
    gun_x_distance_from_player = -8;
    image_x_scale = -1;
}

if weapon_rotation < 270{
    image_y_scale = -1;
}
    
if weapon_rotation < 90{
    image_y_scale = 1;
}
    
if (!weapon = 0) {
    gun_start_x = x + gun_x_distance_from_player;
    gun_start_y = y + gun_y_distance_from_player;
    if weapon = 1 weapon_to_draw = spr_rev;
        
    if weapon = 2 weapon_to_draw = spr_sho;
        
    if weapon = 3 weapon_to_draw = spr_rif;
        
    if weapon = 4 weapon_to_draw = spr_ham;
    
    if weapon != 0 and weapon != 4 {
        draw_sprite_ext(weapon_to_draw, -1, gun_start_x, gun_start_y, 1, image_y_scale, weapon_rotation, c_white, image_alpha);
    }
    if weapon == 4 {
        draw_sprite_ext(weapon_to_draw, -1, gun_start_x, gun_start_y, image_x_scale, 1, 0, c_white, image_alpha);
    }
}