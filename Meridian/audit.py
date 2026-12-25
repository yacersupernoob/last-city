import json,struct,glob,hashlib
from pathlib import Path
imgs=set();ids=set()
for f in sorted(glob.glob('GLB/*.glb')+glob.glob('Kit/*.glb')):
 raw=Path(f).read_bytes();n=struct.unpack_from('<I',raw,12)[0]
 j=json.loads(raw[20:20+n]);rows={}
 for v in j.get('images',[]):
  b=j['bufferViews'][v['bufferView']];start=28+n+b.get('byteOffset',0)
  imgs.add(hashlib.sha256(raw[start:start+b['byteLength']]).hexdigest())
 for o in j['nodes']:
  e=o.get('extras',{})
  if 'Row' in e:rows[e['Row']]=o
  if 'CatalogID' in e:ids.add(e['CatalogID'])
 print(f,len(j['nodes']),len(j['meshes']),len(rows),len(j.get('images',[])),len(imgs))
 if rows:
  a=json.load(open('Checks/F'+Path(f).stem[1]+'.json'));assert len(rows)==len(a)
  for k,r in enumerate(a):
   o=rows[k]
   if not r[2]:assert max(abs(x*.28-y) for x,y in zip(r[3:6],o.get('translation',[0]*3)))<.001
 else: print(j['nodes'])
print('Unique types',len(ids),'Unique texture payloads',len(imgs))
