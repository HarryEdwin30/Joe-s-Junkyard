if !instance_exists(obj_player) or !obj_player.can_move or global.pause exit;
    
if weapon_type = 3 and rif_bullets_left <= 0{
    audio_play_sound(emptygun, 100, false);
}

if weapon_type = 2 and sho_bullets_left <= 0{
    audio_play_sound(emptygun, 100, false);
}
    
if weapon_type = 1 and rev_bullets_left <= 0{
    audio_play_sound(emptygun, 100, false);
}

if weapon_type = 1 and rev_can_shoot = true{
    shoot(mouse_x, mouse_y, rev_damage, rev_penetration);
    
    rev_bullets_left -= 1;
    audio_play_sound(rev_gunshot1, 100, false);
}

if weapon_type = 2 and sho_can_shoot = true{
    var offset = ((point_distance(obj_player.x, obj_player.y, mouse_x, mouse_y)) * sho_accuracy);
    
    for (var i = 0; i < max_pellets; i++) {
        var point_x = irandom_range(mouse_x - offset, mouse_x + offset);
        var point_y = irandom_range(mouse_y - offset, mouse_y + offset);
        shoot(point_x, point_y, sho_damage, sho_penetration);
    }
    sho_bullets_left -= 1;
    audio_play_sound(sho_shot, 100, false);
    sho_shoot_delay = sho_shoot_delay_max;
}


if weapon_type = 3 and rif_can_shoot = true and fire_mode = 1{
    rif_shoot_delay = rif_shoot_delay_max;
    shoot(mouse_x, mouse_y, rif_damage, rif_penetration);
    
    rif_bullets_left -= 1;
    audio_play_sound(rif_gunshot1, 100, false);
}