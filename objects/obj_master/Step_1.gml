if (global.save_game) {
	progress_data.game_day = global.game_day;
    progress_data.hardcore = global.hardcore;
    global.data[$ "game_progress"] = progress_data;
}