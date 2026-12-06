if (global.save_game) {
	data.infected = infected;
    data.hp = hp;
    data.hungry = hungry;
    data.squad = squad;
    
    global.data[$ tag] = data;
}