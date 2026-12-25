import bpy,json,os
for c in bpy.context.scene.collection.children:
 if c.name[:2] not in ('00','04'):continue
 i=int(c.name[:2])
 rows=json.load(open(f'Checks/F{i}.json'))
 for o in c.all_objects:
  if 'CatalogID' not in o or 'Row' not in o:continue
  r=rows[o['Row']]
  if r[2]=='B05' and r[5]==23:o.location.y-=.28*11;r[5]=34
  if r[2]=='I15' and r[3]==42 and r[5]>0:o.location.x-=.28*4;r[3]=38
 json.dump(rows,open(f'Checks/F{i}.json','w'),separators=(',',':'))
 bpy.ops.object.select_all(action='DESELECT')
 for o in c.all_objects:
  if o.type!='CAMERA':o.select_set(True)
 bpy.ops.export_scene.gltf(filepath=os.path.abspath('GLB/'+c.name+'.glb'),export_format='GLB',use_selection=True,export_extras=True,export_lights=True)
bpy.context.preferences.filepaths.save_version=0
bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath('Meridian.blend'),compress=True)
