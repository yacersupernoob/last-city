# LAST CITY — BLACKOUT · Studio version 8

The current playable version is Roblox place 117445638758926, saved as version 8. The Studio folder contains the updated, installed Blender models exported from the Edit data model. Installed.csv maps 897 mesh placements to 364 Roblox mesh IDs and shared texture 81717286502779. The assets use Supernoob Production permissions.

## Restore the updated place locally

LAST-CITY.rbxl is the pre-import base. Keep the original as a rollback copy. In a copy of that file, replace the following three model roots with the corresponding Studio exports using Insert from File. Remove the old root only after checking the new model has loaded. Keep the spawn point and scripts.

| File | Destination | Model name |
|---|---|---|
| Studio/LastCity.rbxm | Workspace | LastCity |
| Studio/Skyline.rbxm | Workspace | Night skyline |
| Studio/Gear.rbxm | ReplicatedStorage → Blackout | Gear |

Keep the saved transforms. Check that only one copy of each root exists, then save the copy and press Play. The GLBs are source assets. Importing them again would duplicate the installed meshes.

# LAST CITY — Phase 01 · Blackout

Open LAST-CITY.rbxl in Roblox Studio. This file includes the full map, lighting, scripts, remotes, and spawn configuration. Press Play to start in reception. No plugin or build step is required.

## Solo test

In Studio with one player, press H for a temporary target highlight or R to restart the phase. These commands are disabled outside Studio. Use Shift to sprint, F for the flashlight, G to drop a fuse, and E to interact. Hold E for two seconds to search.

Recover one fuse on each of floors 1 through 3. Return to the ground-floor panel after each pickup. When power returns, climb either staircase to the roof and enter the helipad ring.

## Source snapshot

The src folders inside Blackout-source.zip mirror the Blackout folders in ServerScriptService, StarterPlayerScripts, and ReplicatedStorage. Config.luau contains the gameplay settings. The place file is authoritative. Refresh these source copies after Studio edits.

ServerScriptService.Blackout.Completed fires with two lists of user IDs, qualified first and eliminated second. Only Phase 01 is implemented.

## Field equipment and movement

Hold Shift or V to sprint for up to eight seconds. Rest to regain stamina. On a controller use L3. On touch devices use the sprint button.

Aim with the camera. Press F or controller Y to switch the flashlight on and off. The initial charge lasts 90 seconds of use. Look at a battery on a landing and press E or controller X to take it. Carry up to two cells alongside one fuse. Press Q or controller L1 to insert one cell for up to 30 additional seconds. Excess charge is lost. Press G or controller B to drop your fuse.

The place includes the Gear models in ReplicatedStorage.Blackout. HazardEffects renders the local visual effects from server-controlled hazard state. The server handles injury, stamina, pickups and flashlight charge.

## Searching furniture

Hold E for two seconds to slide out a drawer or swing open a locker or electrical box. Releasing early cancels the search. Completed searches remain open until reset. Four additional cells are hidden on each of floors 1–3, separate from the fuses. Look at a revealed battery and press E again to pick it up. A full pouch leaves the battery for another player. The landing pickups are still available.

The 14-second opening shows the entrance sealing, the blackout, the power panel and the objective screen. The eight-minute timer begins after the opening. Evacuation uses visual warnings without a siren.

## Map polish

Light fixtures, signs, pipes and rooftop equipment have new mounts. The added supports are anchored and have collision disabled. Dropped fuses rest on the deck in separate positions by color. Spare cells sit on the folder in an open drawer or on the shelf in a locker.

For a Studio check, open a drawer and a locker, take a cell, drop and retrieve a fuse, then run both stair routes and inspect the roof. Check that the fixtures clear the camera and that the furniture resets after restarting.

## Multiplayer and evacuation

Up to 30 participants start in three rows in reception. The centre aisle stays clear for the camera. Look at a container to focus it and hold the interaction button while within reach. The floor display counts completed searches across the team. Direction arrows indicate the general bearing to stairs, the main panel or extraction. They do not reveal hidden fuse locations.

Use the left and right arrows, D-pad or on-screen controls to change spectator targets. The result screen counts your completed searches, battery pickups and installed fuses. The clock on that screen records remaining time when you finished.

Restoring power raises the roof shutters, activates the landing lights and spins up both rotors. The siren stays off. Thunder follows a brief change in lighting. The flashlight dims as charge runs out. Inserting a cell into a depleted light turns it back on.

## Offline checks

From the tests folder in the source archive, run `npm install` and `npm test` using Node.js. These tests compile the Luau sources and exercise gameplay with simulated Roblox objects and timers. Studio is still needed to check the actual camera, rendering, input, physics, network replication and audio.

For a multiplayer Studio test, have two players start searching the same drawer, cancel one search and finish the other. Check the carrier disconnect drop, then install all three fuses. Verify both roof doors, evacuation with less than 90 seconds left, spectator switching and the final participant lists.

## Studio playtest

The panel accepts an interaction on its sign or any of the three sockets. The carried fuse determines which slot fills. The opening now lights the panel locally. Qualifying switches to a moving view of the helipad.

Solo Studio checks covered searches, all three installs, taking and inserting a cell, walking the west staircase, entering extraction, reset, immunity and timeout. The tests used temporary positioning between objectives and a shortened deadline for timeout. Multiplayer and mobile checks remain simulated.
