import bpy,json,os
s=bpy.context.scene
for c in s.collection.children:
 if not c.name.startswith(('00','01','02')):continue
 i=int(c.name[:2])
 rows=json.load(open(f'Checks/F{i}.json'))
 for o in c.all_objects:
  if o.type=='LIGHT' and o.name.startswith('Luminaire') and abs(o.location.y) > 3 and (i or o.location.x<-10):
   o.data.energy*=2.65
  if o.name.startswith('Luminaire') and o.type=='MESH' and abs(o.location.y)>3 and (i or o.location.x<-10):
   r=rows[o['Row']];r[21]=round(r[21]*1.55,3)
 json.dump(rows,open(f'Checks/F{i}.json','w'),separators=(',',':'))
 bpy.ops.object.select_all(action='DESELECT')
 for o in c.all_objects:
  if o.type!='CAMERA':o.select_set(True)
 bpy.ops.export_scene.gltf(filepath=os.path.abspath('GLB/'+c.name+'.glb'),export_format='GLB',use_selection=True,export_extras=True,export_lights=True)
bpy.context.preferences.filepaths.save_version=0
bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath('Meridian.blend'),compress=True)
