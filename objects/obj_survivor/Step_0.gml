if (squad != undefined) {
    if (tag == squad.leader_tag) {
    	y += 1;
    } else {
        switch (squad.state) {
        	case squad_states.idle:
                break;
            case squad_states.follow_leader:
                follow_leader();
                break;
        }
    }
}