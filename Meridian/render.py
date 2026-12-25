import bpy,sys,os
s=bpy.context.scene
for name in sys.argv[sys.argv.index('--')+1:]:
 s.camera=bpy.data.objects['View_'+name]
 s.render.filepath=os.path.abspath('Views/'+name+'.png')
 bpy.ops.render.render(write_still=True)
