delay = 60 * 5 + 60;

if (global.first_opened_for_menu_theme) {
	global.first_opened_for_menu_theme = false;
    audio_play_sound(mus_main_menu_song, 0, false);
} else {
    audio_play_sound(mus_main_menu_song_no_intro, 0, false);
    delay = 0;
}

new_game = function() {
    room_goto(Junkyard);
    global.game_started = true;
    global.data = {};
    
    if (file_exists("data.json")) {
        file_delete("data.json");
    }
}

load_game = function() {
    if (file_exists("data.json")) {
        var _buffer = buffer_load("data.json");
        global.data = json_parse(buffer_read(_buffer, buffer_string));
        buffer_delete(_buffer);
    }
    else {
    	show_debug_message("gng you have no save file");
        audio_play_sound(cant_do_that, 0, false);
        exit;
    }
    
    if (struct_exists(global.data, global.save_key)) {
        var data = global.data[$ global.save_key];
        var room_to_go_to = data.current_room;
        room_goto(room_to_go_to);
        audio_play_sound(bp_select, 0, false);
        global.game_started = true;
    }
}

draw_game_settings = false;