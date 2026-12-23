# LAST CITY · BLACKOUT

Open the .blend file in Blender 5.1. The texture atlas is packed. Gear collections start hidden in the viewport because their models share the origin. Show them one at a time in the Outliner.

The 12 GLBs in Meshes contain visual geometry at 0.28 metres per stud. Placement.json records each object’s source group, original Roblox path, centre in studs, and triangle count. The world is divided into five floors, the helicopter, the skyline and building services. Gear has four separate files.

These are grouped visual exports of the existing place with procedural modeling and detail passes. Objects marked nativeReference are visual stand-ins for Roblox elements such as lights, labels, glass and interactive parts. Retain the original Roblox scripts, collision, pivots, animated parts and effects during integration. Importing these files on top of the original geometry would create duplicate surfaces.

The .blend file and all GLBs were reopened in Blender. The installed version is backed up in the Studio folder alongside the original base place.

SourceParts.json maps each export object to the original part names, world positions, sizes and collision flags. Check the GLB hashes and match within the parent path in Placement.json before swapping visuals. Keep native reference groups and collision behavior intact. See Studio/Installed.csv for the completed installation.
