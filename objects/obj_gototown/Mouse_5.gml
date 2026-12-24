if (global.pause) {
	exit;
}

if (point_distance(obj_player.x, obj_player.y, x, y) < 64) {
    global.need_to_save = true;
	if (room == Junkyard) {
        if (!obj_bossfight_director.been_to_town) {
            obj_bossfight_director.been_to_town = true;
        	room_goto(Town);
        }
    } else if (room == Town) {
        room_goto(Junkyard);
    }
}

/*
 * i think tomorrow i will ask my friend how the map i asked him to draw is going
 * 
 * i asked him to design the map for this game because quite frankly i didn't wanna
 * 
 * and he designed the map for our little vibecoded roblox game
 * 
 * i wonder how long i should stick to the gamemaker engine after i finish this game
 * 
 * well
 * 
 * hopefully when i finish this game my
 * 
 * life will be better or i
 * 
 * i dont know
 * 
 * hhmhmhmhmhmhm
 * 
 * hmhmhm
 * 
 * i uploaded another silly tiktok of me showing off something while listening to furry asmr
 * 
 * im investing
 * 
 * and i genuinely like listening to it so
 * 
 * nhhmhmhmhmhmhm
 * 
 * hmhmhm
 * 
 * my favorite soundfont pack is f zero
 * 
 * its got the trumpets
 * 
 * hmhmhmhmhmmh
 * 
 * i just cut up ma belly
 * 
 * and then i got on here cuz i wanted to add a little "diary?" entry
 * 
 * but idrk what to yap about
 * 
 * you know how cooked i am in the future
 * 
 * you know how bad my grades are
 * 
 * you know how much i hate myself
 * 
 * and you know im a bully
 * 
 * and you know that only about 1% of this game is vibecoded
 * 
 * the other 99% is pure me smashing the keyboard
 * 
 * i uhh played detroit become human
 * 
 * game was super good
 * 
 * i played it for 12 hours in one sitting and beat the game
 * 
 * i couldn't stop playing
 * 
 * well
 * 
 * im probably gonna go cut myself again because im bored asf and
 * 
 * it's only like 12 am
 * 
 * oh yeah and i practiced that song on the drums
 * 
 * im gonna cook tomorrow in band class ong