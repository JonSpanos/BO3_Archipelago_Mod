#using scripts\codescripts\struct;
#using scripts\shared\system_shared;
#using scripts\shared\flag_shared;
#using scripts\shared\array_shared;
#using scripts\shared\util_shared;
#using scripts\zm\_zm_score;

#insert scripts\shared\shared.gsh;

#namespace archi_items;

function RegisterItem(itemName, getFunc,clientField, mapname) {
    item = SpawnStruct();
    item.name = itemName;
    item.map = mapname;
    item.getFunc = getFunc;
    item.clientfield = clientField;
    item.count = 0;

    level.archi.items[itemName] = item;
}

//General/Universal gives
function give_500Points()
{
    foreach (player in getPlayers())
    {
        player zm_score::add_to_player_score(500);
    }
}

function give_50Points()
{
    foreach (player in getPlayers())
    {
        player zm_score::add_to_player_score(50);
    }
}

function give_Victory()
{
    iPrintln("Giving Victory");
    //if in game, end game
    level notify("end_game");
}

function give_Wallbuys()
{
    level.archi.wallbuys_on = true;
}


//The Giant Functions

function give_TheGiantRandomPerk()
{
    //TODO: This doesnt work yet. just setting the flag doesnt do it
    
    //Just set the EE to complete, which auto turns on the machine.
    //level flag::set("snow_ee_completed");
}

//Map Region Give Functions

function give_The_Giant_Animal_Testing()
{
    enableBlocker(5);
    if (checkItem("(The Giant) Power Room"))
    {
        //If power room is on, give us the back entrance
        enableBlocker(10);
    }
}
function give_The_Giant_Garage()
{
    enableBlocker(4);
    if (checkItem("(The Giant) Power Room"))
    {
        //If power room is on, give us the back entrance
        enableBlocker(11);
    }
}
function give_The_Giant_Power_Room()
{
    if (checkItem("(The Giant) Animal Testing"))
    {
        //If Animal Testing is On, give us that entrance
        enableBlocker(10);
    }
    if (checkItem("(The Giant) Garage"))
    {
        //If Garage is On, give us that entrance
        enableBlocker(11);
    }
}
function give_The_Giant_Teleporter_1()
{
    enableBlocker(6);
}
function give_The_Giant_Teleporter_2()
{
    enableBlocker(7);
}
function give_The_Giant_Teleporter_3()
{
    enableBlocker(0);
}


//Simple Give Functions notifies

// Shadows of Evil

function give_Juggernog(mapname)
{
    level notify( "ap_revive_on_"+mapname);
    util::wait_network_frame();
    level notify("ap_specialty_armorvest_power_on_"+mapname);
}

function give_QuickRevive(mapname)
{
    level notify( "ap_revive_on_"+mapname);
    util::wait_network_frame();
    level notify("ap_specialty_quickrevive_power_on_"+mapname);
}

function give_SpeedCola(mapname)
{
    level notify( "ap_revive_on_"+mapname);
    util::wait_network_frame();
    level notify("ap_specialty_fastreload_power_on_"+mapname);
}

function give_DoubleTap(mapname)
{
    level notify( "ap_revive_on_"+mapname);
    util::wait_network_frame();
    level notify("ap_specialty_rof_power_on_"+mapname);
}
	
function give_MuleKick(mapname)
{
    level notify( "ap_revive_on_"+mapname);
    util::wait_network_frame();
    level notify("ap_specialty_additionalprimaryweapon_power_on_"+mapname);
}

function give_Staminup(mapname)
{
    level notify ("ap_staminup_on_"+mapname);
    util::wait_network_frame();
    level notify("ap_specialty_staminup_power_on_"+mapname);
}

function give_Deadshot(mapname)
{
    level notify ("ap_deadshot_on_"+mapname);
    util::wait_network_frame();
    level notify("ap_specialty_deadshot_power_on_"+mapname);
}

function give_WidowsWine(mapname)
{
    level notify ("ap_widowswine_on_"+mapname);
    util::wait_network_frame();
    level notify ("ap_specialty_widowswine_power_on_"+mapname);
}

function give_DeadshotDaiquiri(mapname)
{
    level notify ("ap_widowswine_on_"+mapname);
    util::wait_network_frame();
    level notify ("ap_specialty_deadshot_power_on_"+mapname);
}

function give_ElectricCherry(mapname)
{
    level notify ("ap_widowswine_on_"+mapname);
    util::wait_network_frame();
    level notify ("ap_specialty_electriccherry_power_on_"+mapname);
}

// function give_PackAPunch()
// {
//     level notify ("ap_Pack_A_Punch_on");
//     util::wait_network_frame();
// }

function enableBlocker(number)
{
    if (isdefined(level.archi.blockers) && isdefined(level.archi.blockers[number]))
    {
        level.archi.blockers[number] = true;
    }
}
function checkItem(itemName)
{
    return (isdefined(level.archi.items[itemName]) && level.archi.items[itemName].count>0);
}