local w=workspace
local old=w.BLACKOUT
assert(not game.ServerStorage:FindFirstChild("Staging") and #old:GetChildren()==5)
local atlas={}
for _,p in game.ServerStorage.Rebuild:GetDescendants() do
 if p:IsA("SurfaceAppearance") then
  local k=p.Parent.Name:match("_(%u%u)_")
  if k and not atlas[k] and (p.NormalMap~="" or k=="SG") then atlas[k]=p end
 end
end
for _,container in {old,game.ServerStorage.Rebuild} do
 for _,p in container:GetDescendants() do
  if p:IsA("SurfaceAppearance") then
   local a=atlas[p.Parent.Name:match("_(%u%u)_")]
   if a then
    p.ColorMap=a.ColorMap
    if p.NormalMap~="" then p.NormalMap=a.NormalMap end
    if p.RoughnessMap~="" then p.RoughnessMap=a.RoughnessMap end
    if p.MetalnessMap~="" then p.MetalnessMap=a.MetalnessMap end
   end
  end
 end
end
old.Name="Staging" old.Parent=game.ServerStorage
local m=Instance.new("Model",w) m.Name="BLACKOUT"
game.Lighting.ExposureCompensation=-.48
game.StarterPlayer.CameraMode=Enum.CameraMode.LockFirstPerson
return #old:GetDescendants()
