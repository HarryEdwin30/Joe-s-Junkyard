m_spd = base_spd;

footstep_check();
sprint_check();
obstacle_check();
push_out_of_closed();
var pushers = [obj_survivor, obj_player];
push_away(pushers);
tick_move();