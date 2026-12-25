local p=game.Players.LocalPlayer
local char=p.Character
local h=char.Humanoid
local root=char.HumanoidRootPart
local cam=workspace.CurrentCamera
local run=game:GetService("RunService")
local V=Vector3.new
local dir=V(0,0,0)
run:BindToRenderStep("MeridianWalk",301,function() h:Move(dir,false) end)
local t={} local hits=0
local function go(x,y,z)
 local target=V(x,y,z)
 local start=os.clock()
 repeat
  local diff=target-root.Position
  local d=V(diff.X,0,diff.Z)
  if d.Magnitude<1.05 then break end
  dir=d.Unit
  cam.CFrame=CFrame.lookAt(char.Head.Position,char.Head.Position+d.Unit)
  run.Heartbeat:Wait()
 until os.clock()-start>5
 dir=V(0,0,0)
 local ok=(root.Position-target).Magnitude<2.3
 if not ok then table.insert(t,("Failed %d/%d/%d at %.1f %.1f %.1f"):format(x,y,z,root.Position.X,root.Position.Y,root.Position.Z)) else hits+=1 end
 return ok
end
local function reset(x,y,z)
 char:PivotTo(CFrame.new(x,y+.4,z)) root.AssemblyLinearVelocity=Vector3.zero
 task.wait(.25)
end
local success,err=pcall(function()
 for i=0,3 do
  local y=3+16*i
  reset(-45.33,y,-3)
  go(-45.33,y,-14)
  reset(52,y,-10)
  if go(52,y+8,-36) and go(60,y+8,-36) then go(60,y+16,-11) end
 end
 go(60,67,-3) go(55,67,0) go(1,68,0)
end)
run:UnbindFromRenderStep("MeridianWalk")
return game.HttpService:JSONEncode({mode=p.CameraMode.Name,passed=hits,failed=t,error=err,final=tostring(root.Position)})
