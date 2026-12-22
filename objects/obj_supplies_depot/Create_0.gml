key = "supplies_depot";
    
if (struct_exists(global.data, key)) { //epic copy and paste
	data = global.data[$ key];
} else {
	data = {
        bs: 999,
        scrap: 9999,
        bsc: 3,
    }
}

bs = data.bs;
scrap = data.scrap;
bsc = data.bsc;

gui_x = 1;
gui_y = 1;