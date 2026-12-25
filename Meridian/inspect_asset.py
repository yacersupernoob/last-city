import bpy
print([(o.name,o.type,tuple(o.location),o.parent and o.parent.name) for o in bpy.data.collections['C01_OfficeDesk'].all_objects]);print([(i.name,i.filepath) for i in bpy.data.images])
