/* we need a plan
 * 
 * ---NPC TEAM AND SQUAD SIZES
 * i believe the right squad size for teams is 4-5.
 * how many squads should be on the map each day?
 * i would say 1 squad each day for each team. but how can we make the npcs more challenging as the days go by?
 * should they get more challenging, or should you?
 * i think YOU should get more challenging. if they grow up with you, then it might not
 * feel rewarding when you get better/more stuff to fight them with. in the early days, you should have to avoid them.
 * but later on when you have more guns and ammo and friends, you should be able to fight back.
 * they should drop sacks of stuff upon death.
 * 
 * ---NPC NAMES
 * you should be able to "unlock" their name by asking them
 * you should be able to see the names of npcs by hovering the mouse over them.
 * 
 * ---SQUAD JOINING
 * how should the survivors join the player squad?
 * 
 * ---TEAM OPINIONS
 * i think npcs should have an opinion of the team they are on, if they are on one.
 * but should that opinion be able to change?
 * 
 * should npcs be able to abandon their team?
 * 
 * will relations between npcs change in game, and how?
 * 
 * ---NO TEAMER SQUADS
 * should no-teamers be allowed to have squads?
 * i'd say yes, but in squads of 2-3.
 * 
 * ---NPC INTERACTIONS WITH EACHOTHER
 * how will npcs interact with each other at their camps? like rimworld?????!?!?!?!?!
 * yes, i think it should be like rimworld. they will walk around and ambiguously talk to other npcs.
 * they should be able to compliment, joke, insult, small talk, and basic chat with another, which should be influenced
 * by their relationship with the npc.
 * 
 * npcs in the player squad should have relationships with eachother,
 * but npcs outside the player squad should hold relations with others because the player would not care about that.
 * 
 * 
 * how much personality should they really have?
 * 
 * ---BACKPACKS??!?!?!?!?!?
 * should they have backpacks?????!?!?!?!?!?!
 * */

key = "survivor_master";

if (struct_exists(global.data, key)) {
	data = global.data[$ key];
} else {
    data = {
        initialized: false,
        survivors: [
            [],
            [],
            [],
            []
        ],
        north_relations: irandom_range(-150, -100),
        south_relations: irandom_range(-150, -100),
    }
}

initialized = data.initialized;
survivors = data.survivors;
north_relations = data.north_relations;
south_relations = data.south_relations;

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
        var owned_weapon = irandom_range(1, 3);
        var accuracy = random_range(1, 3);
        var def_aim_speed = random_range(0.5, 1.5);
        var team_relationship = irandom_range(-150, 150);
        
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
            owned_weapon: owned_weapon,
            accuracy: accuracy,
            def_aim_speed: def_aim_speed,
            team_relationship: team_relationship,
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
    }
}

function summon_squad(x, y, team, number_of_members) {
    if (team = teams.player) {
        show_debug_message("no... you can't do that");
    	return;
    }
    if (team == teams.none) {
    	number_of_members = 1;
    }
    var candidate_count = array_length(survivors[team]);
    var iterations = number_of_members;
    if (candidate_count < number_of_members) {
    	iterations = candidate_count;
    }
    
    if (iterations > 0) {
        var members = [];
        for (var i = 0; i < iterations; i++) {
            var member = survivors[team][0];
        	array_push(members, member);
            array_delete(survivors[team], 0, 1);
        }
        
        var leader_tag = undefined;
        var leader = noone;
        var state = squad_states.wander;
        var morale = 100;
        
        var squad = {
            leader_tag: leader_tag,
            leader: leader,
            state: state,
            morale: morale,
        }
        
        var ml = layer_get_id("mainlayer");
        for (var i = 0; i < iterations; i++) {
            if (team != teams.none) {
            	members[i].squad = squad;
            }
            var max_dist = 30;
            if (number_of_members == 1) {
            	max_dist = 0;
            }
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

summoned_squad = false;
function summon_player_squad(x, y) {
    var ml = layer_get_id("mainlayer");
    var max_dist = 64;
    for (var i = 0; i < array_length(survivors[teams.player]); i++) {
    	for (var j = 0; j < 1000; j++) {
            var spawn_x = irandom_range(x - max_dist, x + max_dist);
            var spawn_y = irandom_range(y - max_dist, y + max_dist);
            if (!position_meeting(spawn_x, spawn_y, global.closed_obstacles)) {
                var struct = survivors[teams.player][i];
                instance_create_layer(spawn_x, spawn_y, ml, obj_survivor, struct);
                show_debug_message(struct);
                break;
            }
        }
    }
    survivors[teams.player] = [];
}

if (!initialized) {
	initialize(30, 30, 30);
    initialized = true;
}