# LAST CITY · Act I — BLACKOUT

Open **Studio/Meridian.rbxl** for gameplay development or **Meridian.blend** for art. The five GLBs in **GLB** are independent, world-aligned exports. Use the two View cameras per floor, numbered 00/01 to 40/41. **Views** includes both Cycles renders and Studio captures. StudioWalk shows the live first-person extraction approach.

## Assembly

The starting point was a separate copy of the prior local Act I layout. The imported checkpoints, original local files and V8 remain separate. Blender contains all 295 catalog collections in a disabled source library and uses 112 distinct types in the building and skyline. Textures are packed. The Studio library is in ServerStorage.Rebuild, including the original alternate. Floor heights are 0, 16, 32, 48 and 64 studs. One stud equals 0.28 metres. Blender (X,Y,Z) maps to Studio (X,Z,−Y) divided by 0.28.

The Studio floor install used MCP, GLB row IDs and placement tables to reuse catalog mesh IDs, native architectural parts, light sources and collision proxies. The desktop file picker targeted the original Imports place and was cancelled. Kit/Levels.glb has the sculpted floor numbers. Studio uses editable SurfaceGui numbers instead. Existing Roblox imports need 180 degrees of yaw relative to the Blender reference. Each catalog root places its bounding centre at the position in Checks/F*.json. GLBRow is zero-based. Mesh children retain their original local offsets. Keep all existing pivot hierarchies when editing. GLBs include panel cartridges as separate geometry. Studio starts with the installed cartridges hidden.

Stage*.blend and Level0–4.rbxl are progressive local construction snapshots before final visual and traversal fixes. Intermediate Studio snapshots can contain pending floors under ServerStorage.Staging. Use only the final place for gameplay. The private backup contains the consolidated Blender file and Studio checkpoints. The build utilities require the original LAST_CITY_REBUILD library under Source. They document the initial conversion and successive corrections. Open the finished files directly for editing.

## Gameplay handoff

All gameplay markers live under Workspace.BLACKOUT. Filter CollectionService queries to that model. Room paths include two spaces after the floor number. Props carry CatalogID and GLBRow. Use InteractionId on search targets. Mesh parts are anchored decoration. Use collision proxies or model pivots for proximity checks. Enable touch only where required.

| Tag | Target | Position in studs |
|---|---|---|
| Fuse | 00  Exchange / SECURITY / Fuse_K01 | −35.33, 4.12, −25 |
| Fuse | 02  Records / DISPATCH / Fuse_K02 | 29.33, 35.06, −41 |
| Fuse | 03  Infrastructure / WORKSHOP / Fuse_K03 | −48, 52.12, 41 |
| FusePanel | 03  Infrastructure / POWER / FusePanel | −45.33, 53.06, −34.8 |
| Extraction | 04  Extraction / RooftopExtraction | 0, 67.8, 1 |

Use FuseId K01–K03. Restore InstalledTransparency on the matching K04_FuseA, B and C mesh groups after server validation. The roof trigger is a 13 × 6 × 21 stud volume beside the helicopter. Check character positions against the volume. No round, pickup, power, damage or evacuation logic runs in this map.

- Assign players to the 30 LobbySlot markers through the future spawn controller. Default solo play uses the lobby SpawnLocation.
- Searchable covers 64 props including drawer-equipped cubicles. Door identifies 23 openings. DoorLeaf identifies their parked door assemblies. Author hinge animation and update the proxy when closing a door.
- Hazard covers 14 damage assemblies. StairAccess marks five approaches. The east stair core is the sole vertical route. Keep the lift disabled unless a separate accessible route is implemented.
- Use the five floor models for lighting state changes. Streaming is enabled. Critical interactables use atomic streaming. Test mobile lighting and crowd flow at the stairs before release. Check mesh permissions in the eventual destination universe.

## Verification

Checks/QA.json records the edit scan and solo Studio Play runs. 42 no-jump navigation queries, 19 initial avatar movement segments after corrections, and 46 expanded movement segments passed. FullWalk resets the avatar before each room approach, then walks all four flights continuously to the roof. Routes runs on Server and the walk probes run on Client in Play only. The 30 slot volumes were checked against solid geometry. No 20–30-client load test was performed. One roof view measured 55,884 triangles and 74 draw calls, which does not establish device performance elsewhere.

All five floor packages passed Khronos validation with zero warnings and errors. They share 25 unique embedded image payloads. The Studio map uses 26 distinct material map IDs. Visual parity was checked by floor. Exposure, reflections, text and transparency vary between engines. Checkpoints and test utilities are offline artifacts. The game was not published.
