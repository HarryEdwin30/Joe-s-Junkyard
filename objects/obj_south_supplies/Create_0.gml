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