import bpy,os,sys,math,json,itertools
from pathlib import Path
from mathutils import Matrix,Vector
sys.path.insert(0,os.getcwd())
from plan import *
b=bpy.data
bpy.ops.wm.read_factory_settings(use_empty=True)
sc=bpy.context.scene
sc.world=b.worlds.new('Blue hour');sc.world.use_nodes=True
sc.world.node_tree.nodes.get('Background').inputs[0].default_value=(.083,.145,.265,1)
sc.world.node_tree.nodes.get('Background').inputs[1].default_value=.68
sc.render.engine='CYCLES';sc.cycles.samples=6;sc.cycles.max_bounces=4;sc.cycles.use_denoising=True;sc.cycles.sample_clamp_indirect=5
sc.render.resolution_percentage=100;sc.render.resolution_x=960;sc.render.resolution_y=540
sc.view_settings.look='AgX - Medium High Contrast';sc.view_settings.exposure=.7
bpy.context.preferences.filepaths.save_version=0
def collection(n,par):
 c=b.collections.new(n);par.children.link(c);return c
lib=collection('Source • 295 models',sc.collection)
lib.hide_render=True;lib.hide_viewport=True
src={}
for f in sorted(Path('Source/Blender').resolve().glob('?_*.blend')):
 with b.libraries.load(str(f),link=False) as (fr,to):
  to.collections=[r['collection'] for r in cat.values() if r['source'].endswith(f.name)]
 for c in to.collections:
  lib.children.link(c);src[c.name[:3]]=c
assert len(src)==295
for seq in [b.images,b.materials]:
 seen={}
 for ob in list(seq):
  key=ob.name.split('.')[0]
  if key in seen:
   ob.user_remap(seen[key]);seq.remove(ob)
  else:seen[key]=ob
for im in b.images:
 if im.source=='FILE':
  im.filepath=str(Path('Source/Textures/Atlases',Path(im.filepath).name).resolve());im.pack()
print('Library',len(src),len(b.images),flush=True)
U=.28
T=Matrix(((1,0,0),(0,0,-1),(0,1,0)))
def pos(p):return (T@Vector(p))*U
def rgb(h):return tuple((int(h[k:k+2],16)/255)**2.2 for k in [0,2,4])
def mat(col,kind):
 name=kind+'_'+col
 if name in b.materials:return b.materials[name]
 m=b.materials.new(name);m.use_nodes=True
 p=m.node_tree.nodes.get('Principled BSDF').inputs
 p['Base Color'].default_value=m.diffuse_color=(*rgb(col),1)
 p['Roughness'].default_value={'Metal':.32,'Slate':.29,'Glass':.1}.get(kind,.65)
 if kind=='Metal':p['Metallic'].default_value=.4
 if kind=='Glass':p['Alpha'].default_value=.35
 if kind=='Neon':p['Emission Color'].default_value=m.diffuse_color;p['Emission Strength'].default_value=3
 return m
def obj(n,data):
 o=b.objects.new(n,data);c.objects.link(o);return o
def textmesh(n,string,height,color,depth=.004):
 f=b.curves.new(n,'FONT');f.body=string;f.align_x='CENTER';f.align_y='CENTER';f.size=height;f.extrude=depth;f.bevel_depth=.002;f.bevel_resolution=2
 f.materials.append(mat(color,'Neon'));o=obj(n,f)
 dg=bpy.context.evaluated_depsgraph_get()
 me=b.meshes.new_from_object(o.evaluated_get(dg));b.objects.remove(o,do_unlink=True)
 return obj(n,me)
verts=list(itertools.product([-.5,.5],repeat=3))
faces=[(0,1,3,2),(4,6,7,5),(0,4,5,1),(2,3,7,6),(0,2,6,4),(1,5,7,3)]
meshes={}
def box(n,w,h,d,col,kind):
 key=(w,h,d,col,kind)
 if key not in meshes:
  me=b.meshes.new(n);me.from_pydata([(x*w*U,y*d*U,z*h*U) for x,y,z in verts],[],faces);me.materials.append(mat(col,kind));meshes[key]=me
 return obj(n,meshes[key])
def asset(id,n):
 old=list(src[id].all_objects)
 table={o:o.copy() for o in old}
 for o,t in table.items():
  c.objects.link(t)
  if o.parent:t.parent=table[o.parent]
  else:root=t
  if t.animation_data:
   for dr in t.animation_data.drivers:
    for v in dr.driver.variables:
     for target in v.targets:
      if target.id in table:target.id=table[target.id]
 root.name=n+' • '+cat[id]['asset'];root.location=(0,0,0)
 return root,table.values()
def export(path,objs):
 bpy.ops.object.select_all(action='DESELECT')
 for o in objs:o.select_set(True)
 bpy.ops.export_scene.gltf(filepath=os.path.abspath(path+'.glb'),export_format='GLB',use_selection=True,export_extras=True,export_lights=True,export_yup=True,export_image_format='AUTO',export_draco_mesh_compression_enable=False)
views=[ [(-3,5,2,-8,6,-27),(-41,5,-12,-47,4,-30)], [(-47,21,11,-54,19.8,23),(-12,21,-13,-7,19.6,-33)], [(-40,37,-12,-45,36,-36),(29,37,-14,29,36,-38)], [(-6,53,-11,-9,52,-35),(-43,53,-18,-45,53,-35)], [(26,69,4,-19,69,-4),(-42,70,23,-16,69,0)] ]
floors=[];digits=[];cams=[]
for i in range(5):
 a=plan(i);root=a[0][0];floor=collection(root[1:],sc.collection);floors.append(floor)
 groups={root:floor};pending=[]
 for j,r in enumerate(a):
  path,n,id,x,y,z,w,h,d,*tail=r
  if path not in groups:groups[path]=collection(path.split('/')[-1],floor)
  c=groups[path];p=pos((x,y,z));rot=T@Matrix([tail[k:k+3] for k in (0,3,6)])@T.transposed()
  if id:
   o,children=asset(id,n);pending.append((o,children,p,rot,r));o['CatalogID']=id
  else:
   col,kind,alpha,*etc=tail[9:]
   o=box(n,w,h,d,col,kind)
   o.matrix_world=Matrix.Translation(p)@rot.to_4x4()
   if etc and isinstance(etc[0],str):
    sign=textmesh('Legend '+etc[0],etc[0],.37,etc[1])
    fac=min(1,.91*w*U/max(.01,sign.dimensions.x));sign.scale=(fac,fac,fac)
    sign.location=p+rot@Vector((0,d*U/2+.008,0))
    sign.rotation_euler=(rot@Matrix.Rotation(math.pi,3,'Z')@Matrix.Rotation(math.pi/2,3,'X')).to_euler()
   elif etc:
    l=b.lights.new(n,'POINT');l.color=rgb(col);l.energy=etc[0]*(125 if i==4 else 86);l.shadow_soft_size=.32
    lamp=obj(n+' wash',l);lamp.location=p+Vector((0,0,.32 if y<16*i+5 else -.23))
  o['Row']=j
 bpy.context.view_layer.update()
 for o,children,p,rot,r in pending:
  pts=[t.matrix_world@Vector(v) for t in children if t.type=='MESH' for v in t.bound_box]
  center=Vector([(min(k)+max(k))/2 for k in zip(*pts)])
  o.matrix_world=Matrix.Translation(p-rot@center)@rot.to_4x4()
 c=floor
 marker=textmesh('Level_0'+str(i),'0'+str(i),.646,'ffbf55',.023)
 marker.location=pos((59,16*i+8,7.14) if i<4 else (50.55,71,-7.55))
 marker.rotation_euler=(math.pi/2,0,0 if i<4 else math.pi)
 digits.append(marker)
 for k,v in enumerate(views[i]):
  data=b.cameras.new('Eye');data.lens=20;data.clip_start=.035;data.clip_end=600
  cam=obj(f'View_{i}{k}',data);cam.location=pos(v[:3]);cam.rotation_euler=(pos(v[3:])-cam.location).to_track_quat('-Z','Y').to_euler();cams.append(cam)
 sc.camera=cams[-2]
 bpy.context.view_layer.update()
 print('Floor',i,len(floor.all_objects),flush=True)
 bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath(f'Checks/Stage{i}.blend'),compress=True,copy=True)
c=floors[4]
sun=b.lights.new('Moon','SUN');sun.energy=1.35;sun.color=(.45,.69,1);sun.angle=.18
obj('Moon',sun).rotation_euler=(.7,-.58,-.44)
sc.camera=cams[0]
for area in bpy.context.screen.areas:
 if area.type=='VIEW_3D':area.spaces.active.region_3d.view_perspective='CAMERA'
bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath('Meridian.blend'),compress=True)
export('Kit/Levels',digits)
for i,f in enumerate(floors):
 export('GLB/'+f.name,[o for o in f.all_objects if o.type!='CAMERA'])
