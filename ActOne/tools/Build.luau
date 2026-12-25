-- Edit mode, start from BeforeGameplay.rbxl. A completed pass is a no-op on rerun.
local map=workspace.BLACKOUT
if map:GetAttribute("ActOneBuild") then return "Already installed" end
assert(not map:FindFirstChild("04  Conference"),"Use the saved preinstall checkpoint if an earlier pass was interrupted")
local V,C,R=Vector3.new,CFrame.new,CFrame.Angles
local lib=game.ServerStorage.Rebuild
local function tint(s) return Color3.fromHex(s) end
local function part(p,n,cf,size,col,solid)
 local o=Instance.new("Part")
 o.Name=n o.Anchored=true o.CanTouch=false o.CanCollide=solid==true o.CanQuery=o.CanCollide
 o.Size=size o.CFrame=cf o.Color=tint(col or "2a343d") o.Material=Enum.Material.Metal o.Parent=p
 return o
end
local function sign(p,n,cf,width,height,txt,color)
 local b=part(p,n,cf,V(width,height,.1),"0E1B23")
 local g=Instance.new("SurfaceGui",b) g.Face=Enum.NormalId.Front g.LightInfluence=.05 g.PixelsPerStud=42 g.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud
 local l=Instance.new("TextLabel",g) l.Size=UDim2.fromScale(.94,.76) l.Position=UDim2.fromScale(.03,.12) l.TextScaled=true l.BackgroundTransparency=1 l.Font=Enum.Font.GothamBold l.Text=txt l.TextColor3=tint(color or "A2F2D9")
 return b
end
local function prop(parent,id,x,y,z,yaw,n,solid)
 local m=lib[id:sub(1,1)][id]:Clone()
 m.Name=n or id m:SetAttribute("CatalogID",id)
 local cf,size=m:GetBoundingBox() m.WorldPivot=cf
 m:PivotTo(C(x,y+size.Y/2,z)*R(0,math.rad(yaw or 0),0))
 for _,p in m:GetDescendants() do if p:IsA("BasePart") then p.Anchored=true p.CanCollide=false p.CanTouch=false p.CanQuery=false end end
 if solid then local b=part(m,"Collision",m:GetPivot(),size*.96,nil,true) b.Transparency=1 end
 m.Parent=parent
 return m
end
local function moveRoom(src,parent,dy)
 local m=src:Clone()
 for _,v in m:GetChildren() do if v:IsA("PVInstance") then v:PivotTo(v:GetPivot()+V(0,dy,0)) end end
 m.Parent=parent return m
end
local function relabel(m,a,b)
 for _,v in m:GetDescendants() do
  if v:IsA("TextLabel") and v.Text==a then v.Text=b end
  if v.Name==a then v.Name=b end
 end
 m.Name=b
end
local function strip(m)
 for _,v in m:GetChildren() do
  local id=v:GetAttribute("CatalogID")
  if id and not (v:HasTag("Door") or v:HasTag("DoorLeaf") or id=="J07" or id=="A03" or id=="B17") then v:Destroy() end
 end
end
-- Keep existing diffuse maps, normal maps, surface roughness, sky and two authored light masks.
local count=0
for _,parent in {map,lib} do
 for i,v in parent:GetDescendants() do
  if v:IsA("SurfaceAppearance") then
   local id=tostring(v.EmissiveMaskContent):match("%d+")
   if id and id~="105261786979754" and id~="96921743248402" then
    v.EmissiveMaskContent=Content.none v.EmissiveStrength=0 count+=1
   end
  end
  if i%1000==0 then task.wait() end
 end
end
local g,f1,f2,f3,roof=map["00  Exchange"],map["01  Corporate"],map["02  Records"],map["03  Infrastructure"],map["04  Extraction"]
local f4=f1:Clone() f4.Name="04  Conference" f4:TranslateBy(V(0,48,0))
f4.Access_01.Name="Access_04"
roof.Name="05  Extraction" roof:TranslateBy(V(0,16,0)) roof.Access_04.Name="Access_05"
local floors={g,f1,f2,f3,f4,roof}
local function y(i) return -36+16*i end
for i,m in floors do
 m:SetAttribute("Level",i-1) m:SetAttribute("Elevation",y(i-1))
 for _,v in m:GetDescendants() do
  if v:IsA("TextLabel") then
   if v.Text:match("^%d%d  ") then v.Text=({"00  Reception","01  Offices","02  Executive","03  Technical","04  Conference","05  Roof"})[i]
   elseif v.Text:match("^UP ") then v.Text="STAIR A   /   "..(i==5 and "ROOF" or "0"..i)
   elseif v.Text:match("^%d%d$") then v.Text="0"..(i-1)
   elseif v.Text:match("MERIDIAN.*CLOSED") then v.Text="B   /   STAIR" end
  end
 end
end
for _,m in game.CollectionService:GetTagged("Fuse") do if m:IsDescendantOf(map) then m:Destroy() end end
f2["DEAD FILES"]:Destroy() f2.REGISTRY:Destroy() f2.DISPATCH:Destroy()
moveRoom(f1.DIRECTOR,f2,16) moveRoom(f1.BOARDROOM,f2,16)
local lounge=moveRoom(g.VISITORS,f2,32) relabel(lounge,"VISITORS","LOUNGE")
local power=g.VISITORS strip(power) relabel(power,"VISITORS","POWER")
local panel=f3.POWER.FusePanel panel.Parent=power panel:PivotTo(C(29.33,-31.9,-32)*R(0,math.pi,0))
panel:SetAttribute("InteractionId","Main")
relabel(f3.POWER,"POWER","GENERATORS")
part(power,"Switchboard",C(29.33,-30,-33),V(15,12,.6),"303E47",true)
sign(power,"Power",C(29.33,-28,-32.63)*R(0,math.pi,0),13,1.5,"MAIN   /   3 × FUSE","FFBC60")
for _,x in {24,34.6} do prop(power,"E07",x,-35.9,-31.5,180,nil,true) end
prop(power,"E34",41,-36,-28,-90,nil,true)
prop(power,"E23",17,-36,-27,180,"Tool cabinet",true)
sign(g,"Directions",C(15,-26,-7.4)*R(0,math.pi,0),14,1.7,"POWER   ROOM   →","FFBD60")
sign(g,"Directions",C(3,-26,-7.4)*R(0,math.pi,0),9,1.7,"←   SECURITY")
prop(g.CAFE,"C17",-34,-36,44,0,"Staff locker",true)
prop(f1.BOARDROOM,"C25",4,-20,-41,180,"Print cupboard",true)
prop(f1.BOARDROOM,"C18",0,-20,-41,180,nil,true)
prop(f1.OPERATIONS,"C17",-3,-20,42,0,"Storage locker",true)
prop(f2.BOARDROOM,"D05",-8,-4,-41,180,"Credenza",true)
prop(lounge,"C15",37,-4,-31,180,"End drawer",true)
prop(f3.GENERATORS,"C25",-33,12,-23,180,"Spare parts",true)
prop(f3.WORKSHOP,"C17",-35,12,25,0,"Maintenance locker",true)
for _,f in {f1,f4} do
 local h=f==f1 and -20 or 28
 local k=f.BRIEFING strip(k) relabel(k,"BRIEFING","KITCHEN")
 for _,a in {{"G05",36},{"G16",42},{"G08",48},{"G04",54.5},{"G17",60.5}} do prop(k,a[1],a[2],h,44,0,nil,true) end
 prop(k,"G12",59,h,13,0,nil,true)
 for _,x in {43,55} do
  prop(k,"G01",x,h,28,0,nil,true)
  for _,s in {-1,1} do prop(k,"G02",x,h,28+s*3,s<0 and 180 or 0,nil,true) end
 end
end
local audit=f4.OPERATIONS strip(audit) strip(f4.SALES)
for _,v in f4.SALES:GetChildren() do
 if v:IsA("BasePart") and math.abs(v.Position.X)<1 then v:Destroy() else v.Parent=audit end
end
f4.SALES:Destroy() relabel(audit,"OPERATIONS","AUDITORIUM") relabel(audit,"SALES","AUDITORIUM")
for _,v in audit:GetChildren() do if v:IsA("BasePart") and math.abs(v.Position.X)<1 then v:Destroy() end end
prop(audit,"F02",0,28,41,0,nil,true)
prop(audit,"F06",0,30,46,0)
prop(audit,"F03",-4,29.62,40,0)
prop(audit,"F05",12,28,42,0,nil,true) prop(audit,"F05",-12,28,42,0,nil,true)
prop(audit,"E33",-12,28,38,0,"Podium case",true)
prop(audit,"E33",27,28,31,0,"Rigging case",true)
for _,s in {-1,1} do
 for _,z in {17,22,27,32} do for j=1,6 do prop(audit,"F01",s*3*j,28,z,180,nil,true) end end
 for _,z in {19,26,33,40} do prop(audit,"F07",s*31.3,30,z,90*s) end
end
prop(f4.DIRECTOR,"C15",-39,28,-31,180,"Staff drawer",true)
relabel(f4.DIRECTOR,"DIRECTOR","STAFF") relabel(f4.BOARDROOM,"BOARDROOM","SEMINAR")
relabel(f4.FINANCE,"FINANCE","REGISTRATION") relabel(f4.DESIGN,"DESIGN","PLANNING")
for _,v in f4:GetChildren() do if v:HasTag("Hazard") then v:Destroy() end end
-- Build and parent the larger floor in subtrees.
local shell=Instance.new("Model") shell.Name=f4.Name
for a,b in f4:GetAttributes() do shell:SetAttribute(a,b) end
shell.Parent=map
local batch=0
for _,o in f4:GetChildren() do o.Parent=shell batch+=#o:GetDescendants()+1 if batch>700 then task.wait() batch=0 end end
f4:Destroy() f4=shell floors[5]=f4
workspace.SpawnLocation.Position=V(-6,-35.9,30)
local cloneNames={Tread=true,Return=true,Nosing=true,["Return nosing"]=true,["Half landing"]=true,Landing=true,["Fire break"]=true,["Stair back"]=true,["Landing rail"]=true,Stringer=true,Handrail=true}
for i,f in floors do
 local h=y(i-1)
 local b=Instance.new("Model") b.Name="Stair B"
 local top=i==6
 for _,o in f:GetChildren() do
  if o:IsA("BasePart") and (o.Name=="Core" or o.Name=="Parapet") and o.Position.X< -60 and o.Size.Z>80 then
   local half=o:Clone() half.Parent=f
   for j,s in {o,half} do s.Size=V(s.Size.X,s.Size.Y,41) s.Position=V(s.Position.X,s.Position.Y,j==1 and -27.5 or 27.5) end
  elseif o.Name=="A28" or o.Name=="A29" then o:TranslateBy(V(0,0,13))
  elseif o:IsA("BasePart") and cloneNames[o.Name] then
   local v=o:Clone() v.Position=V(-16-v.Position.X,v.Position.Y,v.Position.Z) v.Parent=b
  end
 end
 part(b,"Deck",C(-72,h-.5,0),V(16,1,16),"4B5259",true)
 part(b,"Screen",C(-80,h+7.5,-17.5),V(.6,15,51),"303d47",true)
 part(b,"Back",C(-72,h+7.5,8),V(16,15,.6),"3B4953",true)
 part(b,"Enclosure",C(-64,h+7.5,-25.5),V(.5,15,35),"354249",true)
 if i==1 then part(b,"Footing",C(-72,h-.5,-25),V(16,1,34),"414953",true) end
 if top then
  part(b,"Roof",C(-72,h+12,-17.5),V(16,1,51),"475361",true)
  part(b,"End",C(-72,h+6,-42),V(16,12,.6),"43515E",true)
  part(b,"Rail",C(-68,h+2,-14.8),V(8,4,.4),"60727A",true)
  part(b,"Divider",C(-72,h+2,-28),V(.4,4,26),"51656B",true)
 end
 sign(b,"Landing",C(-72,h+6,7.6),12,3,"B    /    "..(top and "ROOF" or string.format("%02d",i-1)),"FFCB80")
 sign(b,"Up",C(-68,h+10,-8)*R(0,math.pi,0),7,1.6,top and "EXIT" or "↑   UP")
 sign(b,"Access",C(-63.48,h+10,0)*R(0,-math.pi/2,0),12,1.6,top and "B    /    SHELTER" or "B    /    STAIRS")
 for _,a in {{-72,11,0},{-72,14,-36},{56,14,-36},{56,11,-5}} do
  if not top or a[3]>-30 then
   local lit=part(b,"Backup",C(a[1],h+a[2],a[3]),V(3,.14,.4),"FFDA89") lit.Material=Enum.Material.Neon
   local light=Instance.new("PointLight",lit) light.Brightness=1.4 light.Range=19 light.Color=lit.Color
  end
 end
 b.Parent=f
 if not top then
  sign(f,"Floor B",C(-71,h+12,-41.87)*R(0,math.pi,0),11,2.1,string.format("B    /    %02d   →    %02d",i-1,i))
  sign(f,"Floor A",C(56,h+12,-41.87)*R(0,math.pi,0),11,2.1,string.format("A    /    %02d   →    %02d",i-1,i))
 end
 task.wait()
end
roof.Wayfinding:FindFirstChildWhichIsA("TextLabel",true).Text="05    /    ROOF ACCESS"
roof.Cabin:Destroy()
roof.Rescue.ModelStreamingMode=Enum.ModelStreamingMode.Persistent
for _,p in roof.Rescue:GetDescendants() do if p:IsA("BasePart") then p.CanCollide=false p.CanQuery=false end end
for i,mid in {59,-72} do
 local width=i==1 and 8.4 or 15.6
 local frame=part(roof,"Lock"..i,C(mid,48.62,-8),V(width,9.24,.5),"364754",true)
 frame:SetAttribute("Closed",frame.CFrame)
 frame:AddTag("RoofLock")
 for _,s in {-1,1} do
  local info=sign(roof,"LockFace"..i,C(mid,49,-8+s*.31)*R(0,s==1 and math.pi or 0,0),width*.9,2,"POWER REQUIRED","FF8260")
  info:SetAttribute("LockId",i) info:SetAttribute("Closed",info.CFrame) info:AddTag("RoofLock")
 end
end
-- Seal any slit around the existing stair identifier / face.
part(roof,"A jamb",C(51.5,48.6,-8.25),V(7,9.2,.4),"384B53",true)
local candidates={
 {g.RECEPTION,257,"Reception drawer"},{g.SECURITY,224,"Security cabinet"},{g.CAFE,"Staff locker","Cafe locker"},{power,"Tool cabinet","Tool cabinet"},
 {f1.DIRECTOR,228,"Manager safe"},{f1.FINANCE,315,"Filing cabinet"},{f1.BOARDROOM,"Print cupboard","Printer cupboard"},{f1.OPERATIONS,"Storage locker","Storage locker"},
 {f2.DIRECTOR,228,"Executive safe"},{f2.BOARDROOM,"Credenza","Boardroom credenza"},{f2.RECORDS,521,"Archive cabinet"},{lounge,"End drawer","Lounge drawer"},
 {f3.WORKSHOP,344,"Workshop chest"},{f3.COOLING,510,"Repair drawer"},{f3.GENERATORS,"Spare parts","Spare parts"},{f3.WORKSHOP,"Maintenance locker","Maintenance locker"},
 {audit,"Podium case","Podium case"},{f4.STAFF,"Staff drawer","Staff desk"},{f4.KITCHEN,"G17","Kitchen cupboard"},{audit,"Rigging case","Equipment case"}
}
local used={}
for i,a in candidates do
 local target
 for _,v in a[1]:GetChildren() do if v.Name==a[2] or v:GetAttribute("GLBRow")==a[2] then target=v break end end
 assert(target,"Missing "..a[3])
 target:SetAttribute("SearchLabel",a[3]) target:SetAttribute("InteractionId","S"..i)
 target.ModelStreamingMode=Enum.ModelStreamingMode.Atomic target:AddTag("ActContainer") target:AddTag("Searchable") used[target]=true
end
for _,v in game.CollectionService:GetTagged("Searchable") do if v:IsDescendantOf(map) and not used[v] then v:RemoveTag("Searchable") end end
map:SetAttribute("ActOneBuild",1)
return "Ready: 6 levels / 20 targets / "..count.." surplus masks removed"
