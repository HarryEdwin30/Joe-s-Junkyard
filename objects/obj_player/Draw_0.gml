draw_self();
if (instance_exists(obj_weapon)) {
	obj_weapon.draw_gun_and_bullets();
    //the reason i did this was because when i drew it from the draw event of obj_weapon
    //it would draw the guns under the player
}