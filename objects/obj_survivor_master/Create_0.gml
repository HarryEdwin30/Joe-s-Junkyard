key = "survivor_master";

if (struct_exists(global.data, key)) {
	data = global.data[$ key];
} else {
    data = {
        initialized: false,
        survivors: [
            [],
            [],
            []
        ],
    }
}

initialized = data.initialized;
survivors = data.survivors;

squads = [];

initialize = function(none_size, north_size, south_size) {
    var total_size = none_size + north_size + south_size;
    
    for (var i = 0; i < total_size; i++) {
        var tag = "survivor_" + string(i);
        var team;
        if (none_size > 0) {
        	team = teams.none;
            none_size -= 1;
        } else if (north_size > 0) {
            team = teams.north;
            north_size -= 1;
        } else if (south_size > 0) {
            team = teams.south;
            south_size -= 1;
        }
        
        var gender = irandom_range(0, 2);
        var name = arv(global.name_pool[gender]);
        var sprite = arv(global.human_sprite_pool[gender]);
        var base_hp = 100;
        var hp = base_hp;
        var base_spd = 1;
        var base_stamina = 100;
        var weapon = irandom_range(1, 3);
        var accuracy = random_range(1, 3);
        var def_aim_speed = random_range(1, 5);
        
        var survivor = {
            tag: tag,
            team: team,
            gender: gender,
            name: name,
            sprite: sprite,
            squad: undefined,
            base_hp: base_hp,
            hp: hp,
            base_spd: base_spd,
            base_stamina: base_stamina,
            weapon: weapon,
            accuracy: accuracy,
            def_aim_speed: def_aim_speed,
        };
        
        array_push(survivors[team], survivor);
    }
}

function summon_survivor(x, y, team) { //this needs work
    if (array_length(survivors) > 0) {
        var ml = layer_get_id("mainlayer");
        var survivor = noone;
        var rteam = irandom_range(0, 2);
        if (team != undefined) {
        	survivor = arv(survivors[team]);
        } else {
            survivor = arv(survivors[rteam]);
        }
        instance_create_layer(x, y, ml, obj_survivor, survivor);
        var index = array_get_index(survivors, survivor);
        array_delete(survivors[rteam], index, 1);
    }
}

function summon_squad(x, y, team, number_of_members) {
    if (team == teams.none) {
    	return;
    }
    
    var candidate_count = array_length(survivors[team]);
    var iterations = number_of_members;
    if (candidate_count < number_of_members) {
    	iterations = candidate_count;
    }
    
    show_debug_message(iterations);
    
    if (iterations > 0) {
        var members = [];
        for (var i = 0; i < iterations; i++) {
            var member = survivors[team][0];
        	array_push(members, member);
            array_delete(survivors[team], 0, 1);
        }
        
        var leader_tag = arv(members).tag;
        var leader = noone;
        var state = squad_states.follow_leader;
        
        var squad = {
            members: members,
            leader_tag: leader_tag,
            leader: leader,
            state: state,
        }
        
        array_push(squads, squad);
        
        var ml = layer_get_id("mainlayer");
        for (var i = 0; i < iterations; i++) {
            members[i].squad = squad;
            var max_dist = 30;
            for (var j = 0; j < 1000; j++) { //just in case
            	var spawn_x = irandom_range(x - max_dist, x + max_dist);
                var spawn_y = irandom_range(y - max_dist, y + max_dist);
                if (!position_meeting(spawn_x, spawn_y, global.closed_obstacles)) {
                	instance_create_layer(spawn_x, spawn_y, ml, obj_survivor, members[i]);
                    break;
                }
            }
        }
    }
}

if (!initialized) {
	initialize(10, 20, 20);
    initialized = true;
}