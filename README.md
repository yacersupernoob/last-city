# LAST CITY — Phase 01 · Blackout

Open LAST-CITY.rbxl in Roblox Studio. This file includes the full map, lighting, scripts, remotes, and spawn configuration. Press Play to start in reception. No plugin or build step is required.

## Solo test

In Studio with one player, press H for a temporary target highlight or R to restart the phase. These commands are disabled outside Studio. Use Shift to sprint, F for the flashlight, G to drop a fuse, and E to interact. Hold E for two seconds to search.

Recover one fuse on each of floors 1 through 3. Return to the ground-floor panel after each pickup. When power returns, climb either staircase to the roof and enter the helipad ring.

## Source snapshot

The src folders mirror the Blackout folders in ServerScriptService, StarterPlayerScripts, and ReplicatedStorage. Config.luau contains the gameplay settings. The place file is authoritative. Refresh these source copies after Studio edits.

ServerScriptService.Blackout.Completed fires with two lists of user IDs, qualified first and eliminated second. Only Phase 01 is implemented.

## Field equipment and movement

Hold Shift or V to sprint for up to eight seconds. Rest to regain stamina. On a controller use L3. On touch devices use the sprint button.

Aim with the camera. Press F or controller Y to switch the flashlight on and off. The initial charge lasts 90 seconds of use. Look at a battery on a landing and press E or controller X to take it. Carry up to two cells alongside one fuse. Press Q or controller L1 to insert one cell for up to 30 additional seconds. Excess charge is lost. Press G or controller B to drop your fuse.

The place includes the Gear models in ReplicatedStorage.Blackout. HazardEffects renders the local visual effects from server-controlled hazard state. The server handles injury, stamina, pickups and flashlight charge.
