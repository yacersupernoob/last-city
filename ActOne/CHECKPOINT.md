# BLACKOUT · development checkpoint

Read this first after interruption. Open **Gameplay/ActOne/BLACKOUT.rbxl** in Studio. Use the **Gameplay** Git checkout, branch **gameplay/blackout-act-i**, based on the private **backup/blackout-meridian** at **48263c3**. Keep main (V8), Imports and the original Meridian place separate. No publishing. Source lives here and is installed via Studio MCP, no Rojo. The Studio ID changes after reopening.

## 0 · Scene and rollback
- Saved the current Meridian edit state before making the working copy. qa/BeforeGameplay.rbxl is that byte-for-byte snapshot. No earlier checkpoint or user edit was replaced.
- tools/Inventory.luau wrote qa/Inventory-before.json. Live ground Y is −36, stair A at x52/60, helipad at −19,28.8,0. Four interior floors plus roof. No game scripts, existing test suite, sounds or Act II. 30 lobby slots, max players 30. Original geometry QA is in Meridian/Checks.
- The previous count covered only 26 surface maps. Including 3 mesh textures, 15 emissive masks and 5 sky IDs gives 49. Keep the copy at ≤36 including the sky. No new uploads.
- Next implement ground power, conference level, second core and round. Use original furniture, grouped meshes and available Studio catalog throughout. No external blockers.

## 1a · Traversal and containers
- tools/Build.luau installed on BLACKOUT.rbxl. Ground power, executive suites, 04 Conference and 05 roof, dual cores, dual roof locks, 20 container targets, 30 slots. Inventory in qa/Map.json. Lighting masks consolidated, 36 image IDs including Sky. Re-running installer returned Already installed.
- Next install server round and client controls. Verify no-jump routes, timings and triggers in Play. Source contract in Contract.md.
