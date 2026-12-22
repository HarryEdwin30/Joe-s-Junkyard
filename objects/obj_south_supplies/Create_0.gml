//this copies the chest code

key = "south_supplies";

if (struct_exists(global.data, key)) {
	data = global.data[$ key];
} else {
	data = {
        bs: 112,
        scrap: 324,
        rev_ammo: 174,
        sho_ammo: 947,
        rif_ammo: 150
    }
}

bs = data.bs;
scrap = data.scrap;
rev_ammo = data.rev_ammo;
sho_ammo = data.sho_ammo;
rif_ammo = data.rif_ammo;

draw_gui = false;

obj_x = 390;
obj_y = 148;

draw_take_options = false;

bs_tamount = 0;
scrap_tamount = 0;
rev_tamount = 0;
sho_tamount = 0;
rif_tamount = 0;

rx1 = 100;
ry1 = 140;
rx2 = 530;
ry2 = 340;

draw_outline = false;

drop_rapid_delay_max = 15;
drop_rapid_delay = drop_rapid_delay_max;
time_between_rapid_drops_max = 3;
time_between_rapid_drops = time_between_rapid_drops_max;