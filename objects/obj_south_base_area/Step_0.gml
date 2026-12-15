if (!have_spawns) {
	if (instance_exists(obj_survivor_master)) {
    	spawns = array_length(obj_survivor_master.survivors[teams.south]);
        have_spawns = true;
    }
}
if (!have_dspawns) {
	if (instance_exists(obj_ai_director)) {
    	dspawns = obj_ai_director.teams_available[teams.south].spawns * 4;
        have_dspawns = true;
    }
}
if (!initialized) {
    if (have_spawns && have_dspawns) {
        spawns -= dspawns;
        if (spawns < 0) {
        	spawns = 0;
        }
        spawn_the_bois_REEEEE();
        initialized = true;
    }
}