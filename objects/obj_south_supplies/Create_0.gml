key = "south_supplies";

if (struct_exists(global.data, key)) {
	data = global.data[$ key];
} else {
	data = {
        bs: 0,
        scrap: 0,
        rev_ammo: 0,
        sho_ammo: 0,
        rif_ammo: 0
    }
}

bs = data.bs;
scrap = data.scrap;
rev_ammo = data.rev_ammo;
sho_ammo = data.sho_ammo;
rif_ammo = data.rif_ammo;