local V,C=Vector3.new,CFrame.new
local S=game.ServerStorage
local root=rows[1][2]:split("/")[2]
local f=S.Staging[root]:Clone()
local old={}
local function walk(m)
 if m:GetAttribute("CatalogID") or m:IsA("BasePart") then
  if not m:IsA("BasePart") or m.Transparency~=1 then table.insert(old,m) end
 else for _,v in m:GetChildren() do walk(v) end end
end
walk(f)
local function proxy(m,cf,size,n)
 local p=Instance.new("Part") p.Name=n or "Collision" p.Size=size p.CFrame=cf
 p.Anchored=true p.CanTouch=false p.Transparency=1 p.Parent=m
 return p
end
for i,r in rows do
 local k,path,n,id,x,y,z,w,h,d=table.unpack(r,1,10)
 local cf=C(x,y,z,table.unpack(r,11,19)):Orthonormalize()
 local m=old[k]
 local parent=f:FindFirstChild(path:split("/")[3] or "") or f
 if k>0 then assert(m and m.Name==n, i.." "..n.." "..tostring(m)) old[k]=nil end
 if id~="" then
  if not m then
   m=S.Rebuild[id:sub(1,1)][id]:Clone()
   m.Name=n m:SetAttribute("CatalogID",id)
   m.WorldPivot=m:GetBoundingBox()
   m.Parent=parent
   if id=="C03" then
    m:AddTag("Searchable")
    proxy(m,m:GetPivot(),V(6.3,5.8,4.75))
   elseif n:match("^DoorLeaf") then
    m:AddTag("DoorLeaf")
    proxy(m,m:GetPivot(),V(w,h,.4))
   end
  end
  m:PivotTo(cf)
  if id:sub(1,1)=="M" and id~="M13" then m:AddTag("Hazard") end
  if id=="K04" or id=="E07" then m:AddTag("ElectricalPanel") end
  if m:HasTag("Door") or m:HasTag("Searchable") or m:HasTag("Fuse") or id=="K04" or id=="I01" then
   m.ModelStreamingMode=Enum.ModelStreamingMode.Atomic
   m:SetAttribute("InteractionId",root:sub(1,2).."_"..parent.Name.."_"..n.."_"..i)
  end
 else
  if not m then
   m=Instance.new("Part") m.Name=n m.Anchored=true m.CanTouch=false m.CanCollide=n=="Arrival blade" m.Parent=parent
  end
  m.Size=V(w,h,d) m.CFrame=cf m.Color=Color3.fromHex(r[20]) m.Material=Enum.Material[r[21]] m.Transparency=r[22]
  if type(r[23])=="number" then
   local l=m:FindFirstChildOfClass("PointLight") or Instance.new("PointLight",m)
   l.Brightness=r[23] l.Color=m.Color
   if not k or k==0 then l.Range=16 end
  elseif r[23] then m:FindFirstChildWhichIsA("TextLabel",true).Text=r[23] end
  if n=="Landing" or n=="Half landing" then m:AddTag("StairLanding") end
 end
 m:SetAttribute("GLBRow",i-1)
end
for _,m in old do assert(m.Name=="C01") m:Destroy() end
f:SetAttribute("Level",level)
f:SetAttribute("Elevation",level*16)
f:SetAttribute("Package",root..".glb")
f.Parent=workspace.BLACKOUT
S.Staging[root]:Destroy()
if level==4 then S.Staging:Destroy() end
return root.." "..#rows.." rows "..#f:GetDescendants().." instances"
