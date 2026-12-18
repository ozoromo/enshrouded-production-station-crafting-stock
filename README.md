# enshrouded-production-station-crafting-stock

> This is a AI written QOL mod I had claude make for a private server, feel free to use or fork. No stability or up-to-dateness is guaranteed.

## Install (dedicated server)

1. Stop the server and back up its `savegame/` folder.
2. Download `dbghelp.dll` from the latest
   [Enshrouded Mod Loader (EML) release](https://github.com/Brabb3l/kfc-parser/releases).
3. Put `dbghelp.dll` next to `enshrouded_server.exe`.
4. Download this repository (Code > Download ZIP, or `git clone`), create a `mods` folder
   next to `enshrouded_server.exe` and copy the whole `station_crafting_stock` folder
   into it:

       enshrouded_server.exe
       dbghelp.dll
       mods/
         station_crafting_stock/
           mod.json
           src/mod.lua

5. Start the server. On Windows, start it as usual. On Linux the loader only runs when
   `dbghelp` is overridden, so set `WINEDLLOVERRIDES` for the server process. The
   commands below start the server in the background and follow its log until it exits.

   Proton:

   ```bash
   rm -f ./logs/enshrouded_server.log; WINEDLLOVERRIDES="dbghelp=native,builtin" proton run ./enshrouded_server.exe & ENS_PID=$! ; tail -c0 -F ./logs/enshrouded_server.log --pid=$ENS_PID
   ```

   Wine:

   ```bash
   rm -f ./logs/enshrouded_server.log; WINEDLLOVERRIDES="dbghelp=native,builtin" wine ./enshrouded_server.exe & ENS_PID=$! ; tail -c0 -F ./logs/enshrouded_server.log --pid=$ENS_PID
   ```

6. Set `"enable_console": true` in `eml.json` (created next to the exe on first start) to
   see the loader's output. The mod prints one line per station and
   `station_crafting_stock: 33 station templates patched`. It stops with an error if it
   patches nothing.

### Clients

Try the server alone first. If recipes still show station contents as missing, install
the same way in each player's game folder (next to `enshrouded.exe`; Steam launch option
on Linux: `WINEDLLOVERRIDES="dbghelp=native,builtin" %command%`). If the game does not
start with `dbghelp.dll`, use `dinput8.dll` from the same EML release instead.

### Remove

Delete `mods/station_crafting_stock` and `dbghelp.dll`, then let Steam validate the
server files (`app_update 2278520 validate`).

## What it does

Items lying in production stations (spinning wheel, loom, smelter, kiln, ...) count as
crafting materials in the base, the same way items in magic chests do. Finished wool can
be used in a recipe without carrying it to a chest first.

It is a data patch for [EML](https://github.com/Brabb3l/kfc-parser)
([docs](https://brabb3l.github.io/kfc-parser/eml/usage.html)): it adds the
`keen::ecs::InventoryCraftingStock` component, which vanilla data only gives to magic
chests, to every template that has a `keen::ecs::FactoryStation` component (33 templates
on game version 1.0.2.0, Steam build 27410843).

## Behaviour to expect

- A station has one inventory for inputs and results, so everything in it counts:
  materials queued in a station can be used by other recipes too.
- "Deposit to nearby chests" keeps ignoring stations (`canReceiveAreaDeposit = false`,
  the first setting in `station_crafting_stock/src/mod.lua`).

## Status

- Checked: the mod loads in EML 0.2.0 and patches all 33 station templates of server
  build 27410843; the patched files read back with the component in place.
- Not checked: a running server and the behaviour in game.

## Game updates

EML patches `enshrouded_server.kfc` at every start and keeps the original as
`enshrouded_server.kfc.bak`. After a game update, check that the patched line still
appears; if the server does not start, remove `dbghelp.dll` and wait for an EML release
that supports the new build.
