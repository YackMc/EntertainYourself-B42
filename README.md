# Entertain Yourself for Project Zomboid Build 42

This port targets **42.22** and keeps the original mod ID, `EntertainYourself`. The mod uses Build 42 handcrafting for games, music, reading, and medical practice. Its multiplayer crafting results and XP are handled on the server. Bible quotes are selected by the server after it checks the player's inventory.

## Dedicated server setup

Use the same game build and the same mod files on the dedicated server and every client.

1. Copy the `EntertainYourself` folder from `Contents/mods` into the server's Project Zomboid user directory under `mods` (usually `~/Zomboid/mods`). For a manual install, copy it into each client's equivalent folder too. The versioned file should be at `Zomboid/mods/EntertainYourself/42/mod.info`.
2. Stop the server and add `EntertainYourself` to the semicolon-separated `Mods=` line in `Zomboid/Server/<servername>.ini`. With only this mod enabled, use `Mods=EntertainYourself`.
3. If you distribute this port through Steam Workshop, use the Workshop ID of the item that actually contains the port on the `WorkshopItems=` line. Remove the original Workshop copy from this server's configuration to avoid a duplicate mod ID. This port has no new Workshop ID.
4. Restart the server. Use a disposable save or a copy of your world for the first run.

The port retains the original custom item IDs and most of the original activity behavior. Repeatable activities keep reusable items such as cups, books, flutes, and game pieces where applicable. Paper-cup drinks use Build 42 fluid inputs. Build 41 characters and worlds need their own game-level migration, and existing characters' original Musical Hearing trait and learned songs have no automatic migration to the new registry and recipe IDs.

## Verification

The port was checked against the community vanilla Lua snapshot tagged in its commit history as Build 42.22. Lua syntax, recipe and asset references, JSON translations, and animation XML passed static checks. Mocked server and client checks covered dice placement, crafting mood effects, Bible ownership, quote rate limiting, and presentation dispatch.

Server and client logs confirm dedicated server startup and a successful client join with the mod loaded on 42.22.2. In-game crafting and synchronization with two clients still need verification. Run these checks again on 42.23 before promoting it to your main server.

- Connect two clients and check that handcraft recipes and the Musical Hearing trait appear.
- Roll dice and have the second client pick up the result. Confirm that one roll produces one item and that both clients see the result.
- Practice and play instruments. Check audio, animation, learned-song persistence after reconnecting, and instrument replacement when a banjo string breaks.
- Check card play and reading for stat changes on the crafting player, then check medical recipes for XP and injuries on a disposable character.
- Quote the Bible from the inventory. Check that the quote appears to both clients and that repeated requests within two seconds produce a single quote.
- Mix a paper-cup drink from a qualifying liquor bottle and a water container. Check that both source containers remain and lose the expected fluid volume.

[Build 42.22 vanilla Lua reference](https://github.com/Project-Zomboid-Community-Modding/ProjectZomboid-Vanilla-Lua/tree/3b21e63)
