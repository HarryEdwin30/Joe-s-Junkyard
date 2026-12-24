if (global.hardcore) {
    global.data = {};
    if (file_exists("data.json")) {
        file_delete("data.json");
        show_debug_message("pooooppp");
    }
}