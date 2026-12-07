if (draw_name) {
	draw_set_colour(c_red);
    draw_set_font(smallfontfornames);
    var str_width = string_width(name);
    var xx = x - (str_width / 2);
    var yy = y - 24;
    draw_text(xx, yy, name);
}

if (draw_outline) {
	var x1 = x - 8;
    var y1 = y - 8;
    var x2 = x1 + 16;
    var y2 = y1 + 16;
    draw_set_colour(c_red);
    draw_rectangle(x1, y1, x2, y2, true);
}

/*
draw_set_colour(c_red);
draw_circle(pointer_x, pointer_y, 5, false);