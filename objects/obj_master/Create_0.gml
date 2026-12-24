global.first_opened_for_menu_theme = true;

//randomise the game

randomise();

//global data struct

global.data = {};

if (file_exists("data.json")) {
    var _buffer = buffer_load("data.json");
    global.data = json_parse(buffer_read(_buffer, buffer_string));
    buffer_delete(_buffer);
} else {
    global.data = {};
}

//saving variables

global.save_key = "save";

global.save_game = false;

//game started

global.game_started = false;

global.hardcore = false;

//screen

window_enable_borderless_fullscreen(true);
window_set_fullscreen(true);
fullscreen = true;

//set the audio model spatial audio

audio_falloff_set_model(audio_falloff_linear_distance_clamped);

//set custom sprite

window_set_cursor(cr_none);
cursor_sprite = spr_crosshair;

//menu variable for checking if a menu is open

global.menu = false; //FIXME rework the menu thing (ykwita) so that it's not so fucking annoying

//obstacle arrays

global.closed_obstacles = [];
global.breakable_obstacles = [];
global.opaque_obstacles = [];

//dev control variables

dev_controls_enabled = true;

show_stats = false;

global.godmode = false;
global.invisible = false;
global.zombie_omniscience = false;
global.see_all = false;

spawn_mode = "press";
types = [obj_walker, obj_runner, obj_survivor_test];
max_types = array_length(types) - 1;
type_to_spawn = 0;

gc_handled = false;

set_player_save_spawnpoint = false;

//pausing

global.pause = false;
draw_pause_menu = false;
draw_controls = false;
draw_main_menu_warning = false;
draw_quit_warning = false;

//max distance from containers

global.mdfc = 64;

//set game progress

load_progress();

enum floors {
    grass = 1,
    purple_placeholder = 2,
    dirt = 3,
    wood = 4,
    carpet = 5,
    stone = 6,
    purpcarpet = 7,
    road = 8,
    darkwood = 9,
    bluecarpet = 10,
    tile = 11,
    roadwhite = 12
}

global.zombies = 0;

enum teams {
    none = 0,
    north = 1,
    south = 2,
    player = 3
}

enum genders {
    male = 0,
    female = 1,
    neuter = 2
}

enum squad_states {
    hold = 0,
    wander = 1,
    holy_shit_fucking_run = 2,
    investigate_gunshot = 3,
    combat = 4,
}

enum squad_attacks {
    melee_only = 0,
    fire_at_will = 1,
}

enum weapons {
    none = 0,
    revolver = 1,
    shotgun = 2,
    rifle = 3,
    melee = 4
}

enum relations {
    neutral = 0,
    like = 50,
    dislike = -50,
    love = 100,
    hate = -100
}

global.name_pool = [
    ["Abe"],
    ["Alice"],
    ["Alex"]
]

global.human_sprite_pool = [
    [spr_male1],
    [spr_female1],
    [spr_neuter1]
]

global.need_to_save = false;