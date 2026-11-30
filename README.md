This is a project I've been working on in bits for a long, long time. Nothing in the actual Asterisk code was done with AI, hopefully it would do a better job than I would. I did use AI to do some housekeeping (license file, some git stuff) and maybe to fix some problems I've run into over the years but all of the actual Asterisk dialplan and DB work is my own.

This is an old-school dungeon crawler game I made in Asterisk to be played on a phone. At the start you have 100 points to distribute across Health, Agility, Strength, and Luck. After health the other stats affect either your roll or the affect of your attack or trap survial. I use D&D style d20 dice roll for interactions.

You start at the entrance of a dungeon and move through the maze. You will run into traps which can be survived, and some that can't. There are both random and planned encounters with monsters, if you survive you'll be given some points to redistribute as you want.


Calls start at dungeon,s,1. It will assume your caller ID number as your username but can prompt you for one if it's empty.

This does use a handful of sound files, most I got online but I'm not sure of the source of all of them and if they're OK for commercial use so I'd find new ones before using this publicly. 
I created all of the voice files with MaryTTS. I also have some prompts allow randomly choosing a file so help cut down on repetitiveness but I just copied the original file so they are, in fact, the same sound like:
n2.wav   ne2.wav   nes2.wav   nesw2.wav  new2.wav  ns2.wav   nsw2.wav  nw2.wav
n1.wav  ne1.wav  nes1.wav  nesw1.wav  new1.wav   ns1.wav   nsw1.wav  nw1.wav

Each position in the map is a set of X/Y coordinates and each position has a value of what OTHER directions you can go. For instance:
 select * from movement where id = 53 OR id = 50;

+----+-------+-------+-------+---------+-------------+------+----------+-----------+-------+------------+
| id | yaxis | xaxis | paths | doorway | monster_key | item | trap_key | thing_key | mapno | random_lvl |
+----+-------+-------+-------+---------+-------------+------+----------+-----------+-------+------------+
| 50 |     2 |     5 | nesw  |       0 |           0 |    0 |        0 | S2        |     1 |          1 |
| 53 |     1 |     5 | n     |       0 |           0 |    0 |        0 | startpos  |     1 |          1 |
+----+-------+-------+-------+---------+-------------+------+----------+-----------+-------+------------+

Spot 2/5 has options to go North, East, South or West so the system plays nesw1.wav (or nesw2.wav)
Spot 1/5 can only go North, so you hear n1.wav

The "thing_key" is something important in that room. the first letter denotes what it is. Some show up in movement:

    same => n,GosubIf($["${current_item:0:1}" = "d"]?doorway,s,1)
    same => n,GosubIf($["${current_item:0:1}" = "m"]?attack,s,1(${current_item:1}))
    same => n,GosubIf($["${current_item:0:1}" = "t"]?trap,s,1(${current_item:1}))
    same => n,GosubIf($["${current_item:0:1}" = "s"]?message,s,story(${current_item}))
    same => n,GosubIf($["${current_item:0:1}" = "z"]?stairs,s,1(z${MAPNO},${current_item}))
    same => n,GosubIf($["${current_item:0:1}" = "i"]?itemfind,start,1(${current_item:1}))
    
and some in search:

    same => n,GosubIf($["${current_item:0:1}" = "h"]?hidden(${room_info:1}))
    same => n,GosubIf($["${current_item:0:1}" = "g"]?garbage(${room_info:1}))
    same => n,GosubIf($["${current_item:0:1}" = "w"]?message,s,grafitti(${room_info:1}))
    same => n,GosubIf($["${current_item:0:1}" = "k"]?keys(${room_info:1}))
    same => n,GosubIf($["${current_item:0:1}" = "S"]?story(${room_info:1})) ; Story elements to be searched for have a capital S. Lower case are found automatically in [position(room_check)]
    same => n,GosubIf($["${current_item:0:1}" = "I"]?item(${room_info:1})) ; Items to be searched for have a capital I. Lower case are found automatically in [position(room_check)]
    same => n,GosubIf($["${current_item:0:1}" = "M"]?monster(${room_info:1})) ; disturbed Monsters a capital M. Lower case are found automatically in [position(room_check)]
    same => n,GosubIf($["${current_item:0:1}" = "T"]?trap(${room_info:1})) ; disturbed Traps a capital T. Lower case are found automatically in [position(room_check)]

There are also some half done and abandoned functions in here, like a "torch" mechanic which would give you a jump on battle but I mostly gave up on that.
