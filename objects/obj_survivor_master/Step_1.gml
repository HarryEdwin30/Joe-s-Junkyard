if (global.save_game) {
	data.initialized = initialized;
    data.survivors = survivors;
    data.north_relations = north_relations;
    data.south_relations = south_relations;
    
    global.data[$ key] = data;
}