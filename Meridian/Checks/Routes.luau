local V=Vector3.new
local t={} local count=0
local function check(a,b,name)
 local path=game:GetService("PathfindingService"):CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=false,WaypointSpacing=3})
 path:ComputeAsync(a,b)
 count+=1
 if path.Status~=Enum.PathStatus.Success then table.insert(t,name) end
end
check(V(-6,3,30),V(0,3,0),"spawn")
for i=0,3 do
 local y=i*16+3
 for _,x in {-45.33,-8,29.33,-48,-16,16,48} do
  local z=table.find({-48,-16,16,48},x) and 16 or -16
  check(V(0,y,0),V(x,y,z),i.."/"..x)
 end
 check(V(0,y,0),V(52,y,-11),"hall"..i)
 check(V(52,y,-11),V(60,y+16,-10),"stairs"..i)
end
check(V(60,67,-10),V(0,68,1),"roof")
for _,a in {{-35,3,-21},{29,35,-37},{-48,51,37},{-45,51,-31}} do check(V(0,a[2],0),V(unpack(a)),"objective"..a[1]) end
return count.." tested, failures "..#t.." "..table.concat(t,",")
