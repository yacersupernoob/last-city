import bpy,json,os,math
from mathutils import Matrix,Vector
s=bpy.context.scene
# correct inherited reversed props, measured in Blender local axes
for c in s.collection.children:
 if not c.name.startswith('0'):continue
 i=int(c.name[:2])
 rows=json.load(open(f'Checks/F{i}.json'))
 for o in c.all_objects:
  if 'CatalogID' not in o or 'Row' not in o:continue
  r=rows[o['Row']];id=r[2]
  if id in 'A28 B03 B14 C07 C09 C14 C16 C21 C22 D09 D12 G02 G13 G14 J05 J10 J13 J14 K04 E07 E24 L09 E26'.split() or (id=='D08' and r[5]<0):
   ctr=Vector((r[3]*.28,-r[5]*.28,r[4]*.28))
   o.matrix_world=Matrix.Translation(ctr)@Matrix.Rotation(math.pi,4,'Z')@Matrix.Translation(-ctr)@o.matrix_world
   for k in [9,11,15,17]:r[k]=-r[k]
  if id=='I01':continue
 json.dump(rows,open(f'Checks/F{i}.json','w'),separators=(',',':'))
 bpy.ops.object.select_all(action='DESELECT')
 for o in c.all_objects:
  if o.type!='CAMERA':o.select_set(True)
 bpy.ops.export_scene.gltf(filepath=os.path.abspath('GLB/'+c.name+'.glb'),export_format='GLB',use_selection=True,export_extras=True,export_lights=True)
bpy.context.preferences.filepaths.save_version=0
bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath('Meridian.blend'),compress=True)
