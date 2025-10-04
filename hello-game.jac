node Room {
    has str name;
}

walker Player {
    has str name;

    can enter Room {
        report name + " enters " + here.name;
    }
}

root {
    # make a room
    let cave = spawn Room { name = "Cave Entrance" };

    # put player in the cave
    spawn Player { name = "Hero" } at cave;
}
