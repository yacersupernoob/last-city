import math,json,csv
from pathlib import Path
cat={r['id']:r for r in csv.DictReader(open('Source/AssetCatalog.csv',encoding='utf-8-sig'))}
def plan(i):
 a=json.load(open(f'base{i+1}.json'))
 root=a[0][0]; H=i*16
 cold='a5ddf6';warm='ffb650';red='ff3525';dark='19212a';gold='b58350'
 accent=[warm,'41dbbf','ff8331',cold,red][i]
 def add(name,id,x,y,z,w,h,d,angle,*etc):
  c=round(math.cos(math.radians(angle)),6);s=round(math.sin(math.radians(angle)),6)
  a.append([path,name,id,x,H+y,z,w,h,d,c,0,s,0,1,0,-s,0,c,*etc])
 def box(n,x,y,z,w,h,d,col=dark,m='Metal',ang=0,b=None):
  add(n,'',x,y,z,w,h,d,ang,col,m,0,*([b] if b else []))
 def prop(id,n,x,y,z,ang=0):
  w,h,d=[float(cat[id][k+'_studs']) for k in ('width','height','depth')]
  add(n,id,x,y+h/2,z,w,h,d,ang)
 for j,r in enumerate(a.copy()):
  path,n,id,x,y,z,w,h,d=r[:9]
  if id=='C01' and i==1:
   if z>0:
    a[j]=None;prop('C03','Cubicle',x,0,z,180)
   prop('L07','Memo',x+.93,2.72,z+.82,28)
  if id=='C01' and i==3: prop('L23','Stationery',x+2.25,2.72,z+.63,8)
  if id=='A03':
   s=1 if z>0 else -1
   # leaf parked along return inside the room
   prop(['A18','A15','A17','A19'][i],'DoorLeaf_'+n,x-2.65,0,s*10.62,90)
   prop('J07','Switch_'+n,x+3.4,4,s*8.48,0 if s>0 else 180)
   box('Access strip',x,9.52,s*7.55,4.8,.12,.1,accent,'Neon')
  if n=='Wayfinding' and r[21].startswith('STAIRS'):r[21]='EXIT   /   STAIRS   >'
  if n=='Luminaire' and abs(y-H-12.82)<.01 and z!=0:
   box('Diffuser tray',x,13.005,z,4.54,.24,1.1)
  if n=='Jamb':r[8]=.84
  if n=='Glazing':r[20]=.65
  if n=='Inlay':r[4]=H+.017
  if n=='Status':r[8]=.21
  if n=='Soffit':r[18]='444e59' if i else '584c42'
  if n=='Guide':r[19]='Neon'
  if n=='Luminaire' and z!=0 and abs(z)<46 and i==0 and x<=24 and x>=-24:r[18]='ffce90'
 path=root
 if i<4:
  # Backlit stair number on the opposite side of each approach
  box('Arrival blade',59,6.45,7.48,3.8,12.9,.55)
  box('Beacon edge',60.77,6.45,7.17,.076,12.8,.13,accent,'Neon')
  prop('J14','EgressMap',59,3,7.08)
  prop('J10','Alarm',56,3.5,7.39)
  for x in [-46,-16,15,42]:
   prop('J11','SmokeDetector',x,12.89,3)
   prop('J12','Sprinkler',x,12.83,-3)
  for x in [-59,44]:
   prop('B12','CCTV',x,12.26,5)
  for s in [-1,1]:
   for x in [-51,-34,-17,0,17,34,51]:
    box('Track',x,12.91,s*4.5,15.95,.18,.33)
    for u in [-6,6]:box('Recess',x+u,12.79,s*4.5,1.68,.08,.16,accent,'Neon')
   for x in [-48,-16,16,40]:prop('J12','Sprinkler',x,12.83,30*s)
  for q in range(12):
   box('Return nosing',60,8+(q+1)*2/3-.045,-32.85+(q+1)*1.45-.69,7.51,.09,.12,gold)
  for x in [-55,-25,6,36]:
   for s in [-1,1]:
    box('Direction',x, .035, s*5.2,.17,.026,1.22,accent,'Metal',-40*s)
 if i==0:
  for j in range(-14,15):
   x=-8+j*.81
   box('Walnut canopy',x,12.39,-14,.33,.55,10,'865638' if j%3 else '65412a','Wood')
   if j%4==0:box('Linear amber',x,12.1,-14,.1,.04,8.9,'ffe7a9','Neon')
  for x in [-18,2]:
   box('Lobby brass',x,.013,18,.12,.024,34,gold)
  for x in [-14,-2]:prop('B12','Camera',x,12.3,-28)
  prop('M02','Hazard_Glass',16,.01,4,22)
 if i==2:
  prop('L20','Refuse',-57,0,11)
  prop('M02','Hazard_Glass',-15,.01,4)
 if i==3:
  for x in [-8,29.333]:
   for z in [-17,-28,-39]:
    prop('E10','CableTray',x,10.7,z)
   for s in [-1,1]:
    box('Data lane',x+s*3,.02,-28,.14,.04,36,cold,'Neon')
    box('Cold aisle',x+s*3,11.96,-28,.12,.1,35,cold,'Neon')
 if i==4:
  box('Arrival blade',50.55,5,-7.84,4,10,.38)
  for x in [48,63]:box('Flood',x,11.5,-7.29,.46,.48,.6,cold,'Neon',0,2)
  for z in [-46,46]:
   for x in range(-60,61,20):box('Perimeter light',x,3.7,z,.35,.5,.5,red,'Neon',0,.8)
  for j in range(4):
   box('Landing flood',-19+32*math.cos(j*math.pi/2+.8),1.2,32*math.sin(j*math.pi/2+.8),.72,.2,.72,cold,'Neon',0,2.4)
  for x in [-47,-38,-29,-20,-11,-2,7]:
   box('Pad stripe',x,.03,38,5,.05,.28,gold)
 return [r for r in a if r]
if __name__=='__main__':
 for i in range(5):
  a=plan(i);print(i,len(a));json.dump(a,open(f'Checks/F{i}.json','w'),separators=(',',':'))
