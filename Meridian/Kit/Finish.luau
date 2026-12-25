local root=workspace.BLACKOUT
local V,C=Vector3.new,CFrame.new
local function marker(f,n,pos,tag)
 local p=Instance.new("Part")
 p.Name=n p.Anchored=true p.CanCollide=false p.CanTouch=false p.CanQuery=false p.Transparency=1
 p.Size=V(.3,.3,.3) p.Position=pos p:AddTag(tag) p.Parent=f
 return p
end
for _,f in root:GetChildren() do
 local level=f:GetAttribute("Level")
 local y=level*16
 local blade=f["Arrival blade"]
 local g=Instance.new("SurfaceGui",blade) g.Name="Storey" g.LightInfluence=.05
 g.Face=level==4 and Enum.NormalId.Back or Enum.NormalId.Front
 g.SizingMode=Enum.SurfaceGuiSizingMode.PixelsPerStud g.PixelsPerStud=48
 local l=Instance.new("TextLabel",g)
 l.BackgroundTransparency=1 l.Size=UDim2.fromScale(.88,.23) l.Position=UDim2.fromScale(.06,.24)
 l.TextScaled=true l.Font=Enum.Font.GothamBold l.TextColor3=Color3.fromHex("FFBF55") l.Text="0"..level
 marker(f,"Access_0"..level,V(55,y+3,-5),"StairAccess")
 for _,m in f:GetDescendants() do
  if m.Name=="B05" and m:GetPivot().Z==23 then m:TranslateBy(V(0,0,11)) end
  if m.Name=="I15" and m:GetPivot().X==42 and m:GetPivot().Z>0 then m:TranslateBy(V(-4,0,0)) end
  if m:IsA("Model") and m:HasTag("Hazard") then m:SetAttribute("HazardId","H_"..level.."_"..m:GetAttribute("GLBRow")) end
  if m:IsA("MeshPart") and m.Name:match("^K04_Fuse[ABC]_") then m:SetAttribute("InstalledTransparency",m.Transparency) m.Transparency=1 end
 end
 if level==0 then
  local slots=Instance.new("Folder",f) slots.Name="LobbySlots"
  for n=0,29 do
   local v=V(-14+5*(n%5),3.1,11+5*math.floor(n/5))
   marker(slots,string.format("Spawn_%02d",n+1),v,"LobbySlot")
  end
 end
end
workspace.CurrentCamera.CFrame=CFrame.lookAt(V(-3,5,2),V(-8,6,-27))
return #root:GetDescendants()
