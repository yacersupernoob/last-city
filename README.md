# LAST CITY — Phase 01 · Blackout

Open LAST-CITY.rbxl in Roblox Studio. This file includes the full map, lighting, scripts, remotes, and spawn configuration. Press Play to start in reception. No plugin or build step is required.

## Solo test

In Studio with one player, press H for a temporary target highlight or R to restart the phase. These commands are disabled outside Studio. Use Shift to sprint, F for the flashlight, G to drop a fuse, and E to interact. Hold E for two seconds to search.

Recover one fuse on each of floors 1 through 3. Return to the ground-floor panel after each pickup. When power returns, climb either staircase to the roof and enter the helipad ring.

## Source snapshot

The src folders mirror the Blackout folders in ServerScriptService, StarterPlayerScripts, and ReplicatedStorage. Config.luau contains the gameplay settings. The place file is authoritative. Refresh these source copies after Studio edits.

ServerScriptService.Blackout.Completed fires with two lists of user IDs, qualified first and eliminated second. Only Phase 01 is implemented.
