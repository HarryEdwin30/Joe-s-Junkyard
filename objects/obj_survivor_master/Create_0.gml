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
        ]
    }
}

initialized = data.initialized;
survivors = data.survivors;

initialize = function(none_size, north_size, south_size) {
    var total_size = none_size + north_size + south_size;
    
    for (var i = 0; i < total_size; i++) {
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
        
        var survivor = {
            team: team,
            gender: gender,
            name: name,
            sprite: sprite
        };
        
        array_push(survivors[team], survivor);
    }
}

if (!initialized) {
	initialize(10, 20, 20);
    initialized = true;
}

function summon_survivor(x, y, team) {
    if (array_length(survivors) > 0) {
        var ml = layer_get_id("mainlayer");
        var survivor = noone;
        if (team != undefined) {
        	survivor = arv(survivors[team]);
        } else {
            survivor = arv(survivors[irandom_range(0, 2)]);
        }
        instance_create_layer(x, y, ml, obj_survivor, survivor);
        var index = array_get_index(survivors, survivor);
        array_delete(survivors, index, 1);
    }
}

function summon_squad(number_of_members) {
    //this is where you left off chungus. what were you doing? you know.
}