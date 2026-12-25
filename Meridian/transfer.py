from pathlib import Path
import json,struct
for file in sorted(Path('GLB').glob('*.glb')):
 data=file.read_bytes()
 g=json.loads(data[20:20+struct.unpack_from('<I',data,12)[0]])
 nodes={v['extras']['Row']:v for v in g['nodes'] if 'Row' in v.get('extras',{})}
 i=int(file.stem[1])
 rows=json.load(open(f'Checks/F{i}.json'))
 base=json.load(open(f'base{i+1}.json'))
 for j,r in enumerate(rows):
  ob=nodes[j]
  # Mesh library origins differ between Studio and Blender. Use oriented bounds centres from the placement record.
  if not r[2]:
   r[3:6]=[round(v/.28,4) for v in ob.get('translation',[0]*3)]
  else:assert r[2]==ob['extras']['CatalogID']
  idx=next((k for k,q in enumerate(base) if q[:4]==r[:4] and q[5]==r[5] and abs(q[4]-r[4])<.01),None)
  if idx is not None:base[idx]=[None]
  rows[j]=[idx+1 if idx!=None else 0,*r]
 json.dump(rows,open(f'Kit/Install{i}.json','w'),separators=(',',':'))
 print(i,len(rows),sum(1 for r in rows if not r[0]))
