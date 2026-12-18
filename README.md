# enshrouded-production-station-crafting-stock

Items in production stations (spinning wheel, loom, smelter, kiln, ...) count as crafting
materials in the base, like items in magic chests. Everything in a station counts, queued
inputs included.

> This is a AI written QOL mod I had claude make for a private server, feel free to use or fork. No stability or up-to-dateness is guaranteed.

## Install

> [!WARNING]
> The mod has to be installed on the server **and** on every client. With only the
> server patched, recipes still show station contents as missing.

Both need `dbghelp.dll` from the
[Enshrouded Mod Loader (EML)](https://github.com/Brabb3l/kfc-parser/releases).

### Server

1. Stop the server and back up `savegame/`.
2. Put `dbghelp.dll` next to `enshrouded_server.exe`.
3. Copy the `station_crafting_stock` folder into `mods/` next to the exe.
4. Start the server. On Linux, set the `dbghelp` override:

   ```bash
   # Proton
   rm -f ./logs/enshrouded_server.log; WINEDLLOVERRIDES="dbghelp=native,builtin" proton run ./enshrouded_server.exe & ENS_PID=$! ; tail -c0 -F ./logs/enshrouded_server.log --pid=$ENS_PID
   ```

   ```bash
   # Wine
   rm -f ./logs/enshrouded_server.log; WINEDLLOVERRIDES="dbghelp=native,builtin" wine ./enshrouded_server.exe & ENS_PID=$! ; tail -c0 -F ./logs/enshrouded_server.log --pid=$ENS_PID
   ```

### Client

1. Put `dbghelp.dll` next to `enshrouded.exe`. If the game does not start, use
   `dinput8.dll` from the same EML release instead.
2. Copy the `station_crafting_stock` folder into `mods/` next to the exe.
3. On Linux, set the Steam launch option
   `WINEDLLOVERRIDES="dbghelp=native,builtin" %command%`.

## Notes

- EML patches the game data at every start and logs
  `station_crafting_stock: 33 station templates patched`. Check for that line after a
  game update.
- "Deposit to nearby chests" keeps ignoring stations. To change that, set
  `CAN_RECEIVE_AREA_DEPOSIT` in `station_crafting_stock/src/mod.lua`.
- To remove the mod, delete `mods/station_crafting_stock` and `dbghelp.dll`, then let
  Steam verify the game files.
