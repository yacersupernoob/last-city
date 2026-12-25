import bpy,json,os
for c in bpy.context.scene.collection.children:
 if not c.name.startswith('0'):continue
 i=int(c.name[:2])
 rows=json.load(open(f'Checks/F{i}.json'))
 for o in c.all_objects:
  if 'Row' not in o:continue
  r=rows[o['Row']]
  if r[1]=='Fire break':
   o.location.y=24*.28;o.scale.y=.75;r[5]=-24;r[8]=18
  # Empty guard until three cartridges have been found
  if o.get('CatalogID')=='K04':
   for child in o.children_recursive:
    if child.type=='MESH' and child.name.startswith('K04_Fuse'):
     child.hide_render=True
 json.dump(rows,open(f'Checks/F{i}.json','w'),separators=(',',':'))
 bpy.ops.object.select_all(action='DESELECT')
 for o in c.all_objects:
  if o.type!='CAMERA':o.select_set(True)
 bpy.ops.export_scene.gltf(filepath=os.path.abspath('GLB/'+c.name+'.glb'),export_format='GLB',use_selection=True,export_extras=True,export_lights=True,export_tangents=True)
bpy.context.preferences.filepaths.save_version=0
bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath('Meridian.blend'),compress=True)
