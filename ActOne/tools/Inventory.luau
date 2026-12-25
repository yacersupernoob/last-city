-- Run once in Edit. Export the JSON from _G.MeridianInventory in chunks.
local root = workspace:WaitForChild("BLACKOUT")
local store = game.ServerStorage:WaitForChild("Rebuild")
local t = {map={}, solids={}, lights={}, audio={}, images={}, builtins={}, catalog={}, scripts={}, lighting={}, tags={}, effects={}, settings={}}
local function round(n) return math.round(n*1000)/1000 end
local function vector(v) return {round(v.X),round(v.Y),round(v.Z)} end
local function path(m) return m:GetFullName():gsub("^Workspace%.BLACKOUT%.","") end
local function box(m)
    local cf, size
    if m:IsA("Model") then cf,size=m:GetBoundingBox()
    elseif m:IsA("BasePart") then cf,size=m.CFrame,m.Size
    else return {} end
    local x,y,z=cf:ToOrientation()
    return {pos=vector(cf.Position),size=vector(size),r=vector(Vector3.new(x,y,z)*180/math.pi)}
end
local function image(id,m)
    if id=="" then return end
    local number=id:match("rbxassetid://(%d+)") or id:match("[?&]id=(%d+)")
    local index=number and t.images or t.builtins
    local k=number or id
    if not index[k] then index[k]={example=m:GetFullName(),count=0} end
    index[k].count+=1
end
local function save(target,m,row)
    row.path=path(m)
    row.class=m.ClassName
    row.row=m:GetAttribute("GLBRow")
    row.id=m:GetAttribute("CatalogID")
    row.action=m:GetAttribute("InteractionId")
    if #m:GetTags()>0 then row.tags=m:GetTags() end
    table.insert(target,row)
end
local L=game.Lighting
for _,k in {"Ambient","OutdoorAmbient","Brightness","ClockTime","ExposureCompensation","GlobalShadows","FogEnd","LightingStyle"} do
    pcall(function() t.lighting[k]=tostring(L[k]) end)
end
for _,v in L:GetChildren() do save(t.effects,v,{}) end
t.settings={maxPlayers=game.Players.MaxPlayers,mode=game.StarterPlayer.CameraMode.Name,streaming=workspace.StreamingEnabled,
    radius=workspace.StreamingTargetRadius,minimum=workspace.StreamingMinRadius,authority=workspace.AuthorityMode.Name}
local total=0
for _,service in {workspace,game.ServerStorage,game.StarterPlayer,game.StarterGui,game.ReplicatedStorage,game.ServerScriptService,game.StarterPack,L,game.SoundService,game.MaterialService} do
    for _,m in service:GetDescendants() do
        total+=1
        if total%1000==0 then task.wait() end
        if m:IsA("SurfaceAppearance") or m:IsA("MaterialVariant") then
            for _,k in {"ColorMap","MetalnessMap","RoughnessMap","NormalMap","EmissiveMaskContent"} do
                pcall(function() image(tostring(m[k]),m) end)
            end
        elseif m:IsA("MeshPart") then image(m.TextureID,m)
        elseif m:IsA("SpecialMesh") then image(m.TextureId,m)
        elseif m:IsA("Decal") or m:IsA("ParticleEmitter") or m:IsA("Beam") or m:IsA("Trail") then image(m.Texture,m)
        elseif m:IsA("ImageLabel") or m:IsA("ImageButton") then image(m.Image,m)
        elseif m:IsA("Sky") then
            for _,k in {"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp","SunTextureId","MoonTextureId"} do image(m[k],m) end
        end
        if m:IsA("LuaSourceContainer") then save(t.scripts,m,{}) end
        if m:IsA("Sound") or m:IsA("AudioPlayer") or m:IsA("AudioEmitter") then
            save(t.audio,m,{asset=m:IsA("Sound") and m.SoundId or m:IsA("AudioPlayer") and m.Asset or nil})
        end
        if m:IsDescendantOf(root) then
            for _,tag in m:GetTags() do t.tags[tag]=(t.tags[tag] or 0)+1 end
            if m:IsA("Light") then
                save(t.lights,m,{pos=vector(m.Parent.Position),brightness=m.Brightness,range=m.Range,color=m.Color:ToHex(),enabled=m.Enabled})
            elseif m:IsA("TextLabel") then save(t.map,m,{text=m.Text})
            elseif m:IsA("Folder") or m:IsA("Model") or (m:IsA("BasePart") and not m:IsA("MeshPart") and m.Name~="Collision") then
                local row=box(m)
                if m:IsA("PVInstance") then row.pivot=vector(m:GetPivot().Position) end
                save(t.map,m,row)
            end
            if m:IsA("BasePart") and m.CanCollide then save(t.solids,m,box(m)) end
        elseif m:IsDescendantOf(store) and m:IsA("Model") and m.Parent.Parent==store then
            local row=box(m)
            row.meshes={}
            for _,v in m:GetDescendants() do if v:IsA("MeshPart") then table.insert(row.meshes,v.Name) end end
            t.catalog[m.Name]=row
        end
    end
end
t.scanned=total
_G.MeridianInventory=game.HttpService:JSONEncode(t)
return #_G.MeridianInventory
