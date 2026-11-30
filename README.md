This is a project I've been working on in bits for a long, long time. Nothing in the actual Asterisk code was done with AI, hopefully it would do a better job than I would. I did use AI to do some housekeeping (license file, some git stuff) and maybe to fix some problems I've run into over the years but all of the actual Asterisk dialplan and DB work is my own. I had it make a summary which I stuck at the bottom here as well.

This is an old-school dungeon crawler game I made in Asterisk to be played on a phone. At the start you have 100 points to distribute across Health, Agility, Strength, and Luck. After health the other stats affect either your roll or the affect of your attack or trap survial. I use D&D style d20 dice roll for interactions.

You start at the entrance of a dungeon and move through the maze. You will run into traps which can be survived, and some that can't. There are both random and planned encounters with monsters, if you survive you'll be given some points to redistribute as you want.


Calls start at dungeon,s,1. It will assume your caller ID number as your username but can prompt you for one if it's empty.

This does use a handful of sound files, most I got online but I'm not sure of the source of all of them and if they're OK for commercial use so I'd find new ones before using this publicly. 
I created all of the voice files with MaryTTS. I also have some prompts allow randomly choosing a file so help cut down on repetitiveness but I just copied the original file so they are, in fact, the same sound like:

    n2.wav   ne2.wav   nes2.wav   nesw2.wav  new2.wav  ns2.wav   nsw2.wav  nw2.wav
    n1.wav  ne1.wav  nes1.wav  nesw1.wav  new1.wav   ns1.wav   nsw1.wav  nw1.wav

I made the map in Excel (DungeonMap.csv and DMap.png) and created a list of positions and what adjacent positions are open. Each position in the map is a set of X/Y coordinates and each position has a value of what OTHER directions you can go. For instance:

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



AI Summary
# Asterisk Dungeon Crawler - Architecture & Documentation

An interactive, audio/text-based dungeon crawler game implemented entirely within the **Asterisk PBX dialplan**, utilizing Asterisk dialplan logic
, custom ODBC functions (`FUNC_ODBC`), and a relational database backend.

---

## 1. System Overview & Architecture

The game runs as an Asterisk dialplan application where inbound callers (heroes) navigate a grid-based dungeon system using touch-tone inputs (key
pad navigation). The system tracks player stats, dungeon map coordinates, inventory, monster encounters, traps, doors, and treasures in a relation
al database accessed via Asterisk's ODBC interface.

### Key Components & Configuration Files:
- **`dungeon.conf`**: The main game loop entry point (`[dungeon]`), session handling, timeout management, and routing to movement/subsystems.
- **`hero.conf`**: Player registration, initialization (`[hero_start]`), stat explanation, and recovery/resurrection logic.
- **`compass.conf`**: Navigation engine. Maps keypad inputs (2=North, 6=East, 4=West, 8=South, 5=Search, 1=Inventory, 7=Torch) to GPS coordinates
(`Xgps`, `Ygps`, `mXgps`, `mYgps`) and checks room contents.
- **`attack.conf` & `monsterstats`**: Turn-based combat system handling attack rolls, standard/vicious attacks, spell casting, running away, victo
ries (tombstone logging, item generation), and defeat.
- **`doors.conf`**: Door interaction logic, checking keys (`doorkeys`), and unlocking rooms.
- **`traps.conf`**: Trap detection, agility-based survival checks, trap damage, and sprung trap logging.
- **`search.conf`**: Room search mechanics for hidden rooms, garbage, keys, stories, items, and disturbed monsters/traps.
- **`itemmaker.conf`, `itemhandle`, `itemfind`**: Procedural loot generation based on monster points and hero luck, pulling items from the `storeh
ouse` database table.
- **`stairs.conf`**: Level transitions between different map numbers (`MAPNO`).
- **`random.conf`**: Random encounter triggers during movement based on step counts and monster levels.
- **`db_actions.conf`**: ODBC function definitions (`GET_...`, `PUT_...`) interfacing with the database backend (`asterisk`).

---

## 2. Core Game Loop & Navigation

1. **Start / Authentication**:
   - When a call connects, `[dungeon]` runs `hero_start`.
   - The caller ID (`heronum`) is used to fetch existing player stats (`GET_HERO_STATS`).
   - If the player is new (or a payphone), `newplayer` triggers registration, starting stat assignment (`statmaker`), and an optional rules explai
ner.

2. **Movement & Compass (`compass.conf`)**:
   - Players use the telephone keypad:
     - **2**: North (`y + 1`)
     - **6**: East (`x + 1`)
     - **4**: West (`x - 1`)
     - **8**: South (`y - 1`)
     - **5**: Search room (`search.conf`)
     - **1**: Open inventory (`inventory.conf`)
     - **7**: Use torch (`message.conf` / torch handle)
   - Movement updates coordinates and checks validity using `GET_MOVEMENT_GPS`. If invalid, plays "Wrong Way" (`ww`).
   - Each step increments `stepcount` and introduces a random chance of triggering a `random-encounter`.

3. **Room Inspection (`position` in `compass.conf`)**:
   - When entering a valid room, `GET_MOVEMENT_ROOM_INFO` retrieves room contents delimited by `^` (e.g., doors `d`, monsters `m`, traps `t`, stor
ies `s`, stairs `z`, items `i`).
   - Subroutines are dynamically called based on the prefix of each item in the room.

---

## 3. Subsystems

### Combat (`attack.conf`)
- **Turn Sequence**: Alternates between Hero (`H`) and Monster (`M`).
- **Actions**:
  1. Standard Attack (Compares attack roll vs target agility).
  2. Vicious Attack (Higher risk/reward multiplier).
  3. Runaway (Attempts escape based on agility).
  4. Cast Spell (Invokes `spell_handler`).
- **Victory & Defeat**: Defeating a monster records a tombstone (`PUT_DUNGEON_MONSTER_TOMBSTONE`), updates health, grants points, and triggers `it
emmaker` for loot drops. Defeat triggers `defeat.conf`.

### Doors & Keys (`doors.conf`)
- Rooms with doors (`d`) require keys (`doorkeys`) to open.
- Players can use a key (decrementing `doorkeys` and logging via `PUT_DUNGEON_OPEN_DOOR`) or walk away.

### Traps (`traps.conf`)
- Traps (`t`) evaluate hero agility against trap agility.
- Success logs a sprung trap (`PUT_DUNGEON_SPRUNG_TRAP`) and plays survival audio. Failure applies damage (`trap_damage`), checking for player def
eat.

### Item Drops & Loot (`itemmaker.conf`)
- Loot rarity and level are calculated using monster points + hero luck.
- Items are categorized into Weapons, Torches, Doorkeys, and Health, retrieved from the `storehouse` table and offered to the player.

---

## 4. Database Integration (`db_actions.conf`)

The game relies heavily on Asterisk's `FUNC_ODBC` integration (`prefix=GET` and `prefix=PUT`), executing parameterized SQL queries against the `as
terisk` DSN:
- **Players**: `players` table tracks `caller_id`, `hero_health`, `hero_agility`, `hero_strength`, `hero_luck`, `weapon_mod`, `weapon_name`, `torc
h`, `doorkeys`, `hero_spells`, etc.
- **Sessions**: `sessions` table tracks active game state (`gps_xpos`, `gps_ypos`, `mapno`, `stepcount`, `cleared_rooms`, `doors`, `traps`, `tombs
tones`).
- **Dungeon & Monsters**: `movement`, `monster`, `storehouse`, `traps`, and `spellbook` tables static data.

---
*Documentation automatically synthesized from Asterisk dialplan configuration files.*
