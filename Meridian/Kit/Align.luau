local f=workspace.BLACKOUT[rows[1][2]:split("/")[2]]
local count=0
for _,m in f:GetDescendants() do
 local j=m:GetAttribute("GLBRow")
 if j then
  local r=rows[j+1]
  assert(r[3]==m.Name)
  if m:IsA("Model") then
   local cf=CFrame.new(r[5],r[6],r[7],table.unpack(r,11,19)):Orthonormalize()*CFrame.Angles(0,math.pi,0)
   m:PivotTo(cf)
   count+=1
  end
 end
 if m:IsA("MeshPart") and m.Name:match("_glass") then m.Transparency=m.Name:match("K04") and .86 or .59 end
end
if level==4 then
 f.Cabin.Position=Vector3.new(-17,69.8,7)
end
return count
