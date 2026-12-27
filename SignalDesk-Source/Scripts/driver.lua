-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
-- SignalDesk / TSW6. Work only on the game thread, in response to short-lived local requests.
local _, root = ...
assert(type(root) == "string", "Run driver.lua via main.lua")
local H=require("UEHelpers")
local function read(file)
 local f=io.open(root..file,"rb")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if not f then return "" end
 local b=f:read(384) or "" f:close() return b
end
local function write(file,data)
 local f=assert(io.open(root..file,"wb")) f:write(data) f:close()
end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
local function safe(fn,alt)
 local ok,v=pcall(fn)
 if ok and v~=nil then return v end
 return alt
end
local function valid(x) return x and x:IsValid() end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
local function name(o) return o:GetFName():ToString() end
local function str(v) if type(v)=="string" then return v end return v:ToString() end
local function clean(v) return (tostring(v):gsub("[%c]"," ")) end
local function row(...)
 local t={...} for i,v in ipairs(t) do t[i]=clean(v) end
 return table.concat(t,"\t")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
end
local function enums(n)
 local m={}
 local ok,err=pcall(function()
  local e=StaticFindObject("/Script/TS2Prototype."..n)
  e:ForEachName(function(k,v) m[v]=str(k):match("([^:]+)$") end)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 end)
 if not ok then m.err=tostring(err) end
 return m
end
local aspectMap,lockMap
local function aspect(c)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if not valid(c) then return "?", "?" end
 local t=safe(function() return c:GetCDO().AspectClass end,-1)
 return aspectMap[t] or tostring(t),name(c)
end
local function key(o) return string.format("%X",o:GetAddress()) end
local last=read("request.txt")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
local original=... 
local current=original.world or ""
local allowed={Stop=true,Approach=true,Clear=true}
local function gid(g) return string.format("%08X%08X%08X%08X",g.A & 0xffffffff,g.B & 0xffffffff,g.C & 0xffffffff,g.D & 0xffffffff) end
local function rails(pc,pos,scene,radius,view,px,py)
 if not pos then return end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local x,y=px,py
 local reach=(radius>0 and radius or 1000)*100+500
 local vx,vy,rx,ry=x,y,reach,reach
 if view then vx,vy,rx,ry=table.unpack(view) end
 local full=rx==100000000 and ry==100000000
 local cache=original.crossAtlas
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if not cache then
  cache={tiles={},nodes={},pages={},nextCheck=0}
  original.crossAtlas=cache
 end
 if os.time()>=cache.nextCheck or (full and not cache.loadingFull) then
  cache.loadingFull=full
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  cache.nextCheck=os.time()+12
  for _,a in ipairs(FindAllOf("TrackNetworkActor") or {}) do
   local n=a:GetFullName()
   local i,j=n:match("_x(%-?%d+)_y(%-?%d+)")
   if not cache.tiles[n] then cache.tiles[n]={x=tonumber(i),y=tonumber(j)} end
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 end
 local function guid(g) return string.pack("iiii",g.A,g.B,g.C,g.D) end
 local need,rank,remaining=nil,math.huge,0
 for n,t in pairs(cache.tiles) do
  if not cache.pages[n] and (not t.retry or t.retry<=os.time()) then
   local a=t.x and math.abs(t.x-vx/100000) or 0
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   local b=t.y and math.abs(t.y-vy/100000) or 0
   if full or a<rx/100000+1.8 and b<ry/100000+1.8 then
    remaining=remaining+1
    local d=a*a+b*b
    if d<rank then need,rank=n,d end
   end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
 end
 if need then
  local batchStart,processed=os.clock(),0
  for _,a in ipairs(FindAllOf("TrackNetworkActor") or {}) do
   local tileName=a:GetFullName()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   local meta=cache.tiles[tileName]
   if (not full and tileName==need) or (full and meta and not cache.pages[tileName] and (not meta.retry or meta.retry<=os.time())) then
    need=tileName
    meta.retry=os.time()+10
    local ns,rs=a.Nodes,a.Ribbons
    local page={minX=math.huge,minY=math.huge,maxX=-math.huge,maxY=-math.huge}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    for i=1,#ns do
     local n=ns[i] local o={}
     if valid(n) and n:GetPosition(o) and o.X then local node={o.X,o.Y,""}
      cache.nodes[guid(n.NodeGuid)]=node
      if n:GetRibbonCount()>2 then
       node[3]="?"
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
       pcall(function()
        local j=n:GetJunction()
        if valid(j) and not j.bBroken and (name(j:GetClass())=="NetworkCrossingJunction" or name(j:GetClass())=="NetworkSingleSlipJunction" or name(j:GetClass())=="NetworkDoubleSlipJunction") then
         local cls=name(j:GetClass())
         local links={cls=="NetworkCrossingJunction" and "X" or "L",gid(j.IngoingRibbonConnection1.RibbonGuid),gid(j.OutgoingRibbonConnection1.RibbonGuid),gid(j.IngoingRibbonConnection2.RibbonGuid),gid(j.OutgoingRibbonConnection2.RibbonGuid)}
         if cls~="NetworkCrossingJunction" then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
          links[6]=gid(j.CrossingRibbonConnection1.RibbonGuid)
          links[7]=gid(j.CrossingRibbonConnection2.RibbonGuid)
          if cls=="NetworkDoubleSlipJunction" then
           links[8]=gid(j.CrossingRibbonConnection3.RibbonGuid)
           links[9]=gid(j.CrossingRibbonConnection4.RibbonGuid)
           links[10]=gid(j.SlippingRibbonConnection1.RibbonGuid)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
           links[11]=gid(j.SlippingRibbonConnection2.RibbonGuid)
          else links[8]=gid(j.SlippingRibbonConnection.RibbonGuid) end
         end
         node[3]=table.concat(links,",")
        elseif valid(j) and name(j:GetClass())=="Network3WayJunction" and not j.bBroken then
         node[3]=table.concat({gid(j.JctGuid),gid(j.IngoingRibbonConnection.RibbonGuid),gid(j.OutgoingRibbonConnection.RibbonGuid),gid(j.TurnoutRibbon1Connection.RibbonGuid),gid(j.TurnoutRibbon2Connection.RibbonGuid)},",")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
        elseif valid(j) and name(j:GetClass())=="NetworkTurnoutJunction" and not j.bBroken then
         node[3]=table.concat({gid(j.JctGuid),gid(j.IngoingRibbonConnection.RibbonGuid),gid(j.OutgoingRibbonConnection.RibbonGuid),gid(j.TurnoutRibbonConnection.RibbonGuid)},",")
        end
       end)
      end end
    end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    for i=1,#rs do
     local r=rs[i]
     if valid(r) and r.bIsShownOn2DMap and valid(r.Curve) then
      local v,c=r.CachedStartPosition,r.Curve
      local u,l=c.StartTangent2D,c.Length
      page[#page+1]={v.X,v.Y,u.X,u.Y,l,guid(r.EndNodeGuid),guid(r.StartNodeGuid),gid(r.RibbonGuid),gid(r.StartNodeGuid),gid(r.EndNodeGuid)}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      page.minX=math.min(page.minX,v.X-l)
      page.maxX=math.max(page.maxX,v.X+l)
      page.minY=math.min(page.minY,v.Y-l)
      page.maxY=math.max(page.maxY,v.Y+l)
     end
    end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if #rs>0 or #ns>0 then cache.pages[need]=page end
    processed=processed+1
    if not full or processed>=10 or os.clock()-batchStart>=0.014 then break end
   end
  end
 end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if full then
  if need then return "",remaining end
  cache.loadingFull=false
 end
 local out={}
 for _,page in pairs(cache.pages) do
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if full or vx+rx>=page.minX and vx-rx<=page.maxX and vy+ry>=page.minY and vy-ry<=page.maxY then
   for _,r in ipairs(page) do
    local a,b,u,v,l,g=table.unpack(r)
    local n=cache.nodes[g]
    if n and (full or math.abs(a-vx)<rx+l and math.abs(b-vy)<ry+l) then
     local dx,dy=n[1]-a,n[2]-b
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
     local cx,cy=a+u*l/2,b+v*l/2
     if dx*dx+dy*dy<(l+200)^2 and (full or math.min(a,n[1],cx)<=vx+rx and math.max(a,n[1],cx)>=vx-rx and math.min(b,n[2],cy)<=vy+ry and math.max(b,n[2],cy)>=vy-ry) then
      out[#out+1]=string.format("T\t%.1f\t%.1f\t%.1f\t%.1f\t%.1f\t%.1f",a-x,b-y,n[1]-x,n[2]-y,u*l,v*l)
      local sn=cache.nodes[r[7]]
      out[#out+1]=row("G",r[8],r[9],r[10],l,sn and sn[3] or "?",n[3],".")
     end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    end
   end
  end
 end
 return table.concat(out,"\n"),remaining
end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
local function crossings(pawn,id,cmd)
 local groups={}
 for _,o in ipairs(FindAllOf("SignalActivatedLevelCrossingActor") or {}) do
  if valid(o) and name(o:GetClass()):match("^BP_USA_LevelCrossingLight") then
   local n=str(o.LevelCrossingName)
   if n~="" and n~="None" then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    local g=groups[n] or {actors={},d=math.huge,token=key(o)}
    groups[n]=g
    g.actors[#g.actors+1]=o
    if key(o)<g.token then g.token=key(o) end
    if valid(pawn) then g.d=math.min(g.d,o:GetDistanceTo(pawn)/100) end
   end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
 end
 original.gates=original.gates or {}
 local lines={}
 for n,g in pairs(groups) do
  local count,closed=0,0
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local mode=original.gates[n] or "auto"
  local hit=id==g.token and cmd
  local st=g.actors[1]:GetCurrentCrossingState()
  if hit then
   assert(hit=="up" or hit=="down" or hit=="auto" or hit=="warn","unknown gate action")
   mode=hit
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   original.gates[n]=mode
  end
  for _,o in ipairs(g.actors) do
   local anim=safe(function() return o.Arm:GetAnimInstance() end)
   if hit then
    local s=mode=="auto" and o:GetCurrentCrossingState() or ({up=0,down=2,warn=1})[mode]
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    o:SetState(s)
    if valid(anim) and s~=1 then anim.Closed=(s==2 or s==3) end
   end
   if valid(anim) and type(anim.Closed)=="boolean" then
    count=count+1
    if anim.Closed then closed=closed+1 end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   end
  end
  if hit then return true end
  if count>0 and g.d<math.huge then
   lines[#lines+1]=row("C",g.token,n,math.floor(g.d),st,count,closed,mode)
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 end
 if cmd then error("crossing unloaded") end
 return table.concat(lines,"\n")
end
-- Only unlock after sustained horizontal displacement of the actual driver pawn.
local function movedAfterSpawn(scene,pawn,x,y,now)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local a=original.motion
 if not a or a.scene~=scene or a.pawn~=pawn then
  original.motion={scene=scene,pawn=pawn,x=x,y=y,at=now,stable=now,steps=0}
  return false
 end
 if a.ready then return true end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local dt=now-a.at
 if dt<80 then return false end
 local dx,dy=x-a.x,y-a.y
 local d=math.sqrt(dx*dx+dy*dy)
 a.x=x a.y=y a.at=now
 if dt>2000 or d>math.max(300,dt*12) then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  a.stable=now a.base=nil a.steps=0
 elseif not a.base then
  if d>5 then a.stable=now end
  if now-a.stable>=1200 then a.base={x,y} end
 elseif d>=3 then
  if not a.last or now-a.last>900 then a.steps=0 a.base={x-dx,y-dy} a.first=now end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  a.last=now a.steps=a.steps+1
  local u,v=x-a.base[1],y-a.base[2]
  if a.steps>=3 and now-a.first>=250 and u*u+v*v>=10000 then a.ready=true end
 end
 return a.ready==true
end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558

local function handle(msg)
 local body,kind,ox,oy,rw,rh=msg:match("^(.-) V([AF]) (%-?%d+) (%-?%d+) (%d+) (%d+)$")
 if body then msg=body end
 local start=os.clock()
 local ticket,action,id,arg,world=msg:match("^(%d+)%s+(%w+)%s+(%w+)%s+([%w_%-]+)%s+(%w+)%s*$")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 assert(ticket,"request")
 local now=os.time()
 assert(math.abs(now-tonumber(ticket:sub(1,10)))<10,"expired")
 local pc=H.GetPlayerController()
 if not valid(pc) then write("state.tsv",row(ticket,"0","NO_WORLD","").."\nEND\n") return end
 local w=pc:GetWorld()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if not valid(w) then error("No world") end
 local scene=key(w)
 if original.world~=scene then for i in pairs(original) do if i~="pump" then original[i]=nil end end original.world=scene end
 local pawn=pc:K2_GetPawn()
 local pos=safe(function() return pawn:K2_GetActorLocation() end)
 local px,py=0,0
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if pos then
  local org=StaticFindObject("/Script/Engine.Default__GameplayStatics"):GetWorldOriginLocation(pc)
  px,py=math.floor(org.X+pos.X+0.5),math.floor(org.Y+pos.Y+0.5)
 end
 local probeReady=false
 if pos and valid(pawn) and not w:GetFullName():find("FrontendLevel",1,true) and name(pawn:GetClass())=="TS2DefaultDriverPawn_C" then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  probeReady=movedAfterSpawn(scene,key(pawn),px,py,tonumber(ticket))
 elseif not original.motion or not original.motion.ready then
  original.motion=nil
 end
 local view=nil
 if body and pos then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  view={tonumber(ox)+(kind=="F" and px or 0),tonumber(oy)+(kind=="F" and py or 0),tonumber(rw),tonumber(rh)}
 end
 if action=="cab" or action=="power" or action=="afb" or action=="cruise" or action=="guard" then
  local driver=pawn
  if name(driver:GetClass())~="TS2DefaultDriverPawn_C" then
   driver=(FindAllOf("TS2DefaultDriverPawn_C") or {})[1]
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
  assert(valid(driver),"no driver")
  local seat=driver:GetAttachedSeatComponent()
  assert(valid(seat),"no seat")
  local owner=seat:GetOwner()
  assert(valid(owner) and name(owner):find("BR146%-2"),"BR146 only")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local side=name(seat):match("Driver_([FB])")
  assert(side,"unknown cab")
  local v=owner.RailVehicleViewComponent:GetRailVehicleComponent()
  assert(valid(v),"no vehicle")
  local function lever(n)
   local h=owner[n.."_"..side]:GetVirtualHIDComponent()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   assert(valid(h) and name(h:GetClass())=="IrregularLeverComponent","unknown lever")
   return h
  end
  local t,a,b=lever("Throttle"),lever("AFB_Speed"),lever("AFB")
  local setting=FindAllOf("TS2GameUserSettings")[1]
  assert(valid(setting),"settings unavailable")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local token=key(seat)
  if action~="cab" then
   assert(scene==world and token==id and not v:IsDerailed(),"cab changed")
   local n=tonumber(arg)
   assert(n and n>=0,"invalid value")
   if action=="guard" and n<=1 then setting:SetDisableJunctionDerail(n==1)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   elseif action=="cruise" and n<=1 then
    assert(n==0 or a:GetCurrentOutputValue()>0,"set target first")
    b:SetNormalisedInputValue(n)
   elseif action=="power" and n<=100 then
    local x=n==0 and 0 or .1+.009*n
    assert(math.abs(t:CalcOutputValueForInputValue(x)-(n==0 and -1 or n/100))<.02,"unsupported lever")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    t:SetNormalisedInputValue(x)
   elseif action=="afb" and n<=160 and n%5==0 then
    local lo,hi=nil,nil
    for i=0,200 do
     if math.abs(a:CalcOutputValueForInputValue(i/200)-n)<.1 then lo=lo or i hi=i end
    end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    assert(lo,"unsupported speed")
    a:SetNormalisedInputValue((lo+hi)/400)
   else error("invalid operation") end
   write("state.tsv",row(ticket,scene,"SENT",w:GetFullName()).."\nEND\n")
   return
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local data=row("D",token,side,v:GetForwardsVelocity(),t:GetCurrentOutputValue(),a:GetCurrentOutputValue(),b:GetCurrentOutputValue(),setting.DisableJunctionDerail and 1 or 0,v:IsDerailed() and 1 or 0,str(owner["TrainBrake_"..side]:GetCurrentPositionString()),str(owner["DynamicBrake_"..side]:GetCurrentPositionString()),str(owner["Throttle_"..side]:GetCurrentPositionString()))
  write("state.tsv",row(ticket,scene,"READ",w:GetFullName(),0).."\n"..data.."\nEND\n")
  return
 end
 -- Read only position between heavy device snapshots.
 if action=="live" and view and view[3]==100000002 and view[4]==100000002 then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if not pos then error("position unavailable") end
  write("state.tsv",row(ticket,scene,"READ",w:GetFullName(),math.floor((os.clock()-start)*1000),px,py,0).."\nP\nEND\n")
  return
 end
 local full=view and view[3]==100000000 and view[4]==100000000
 local devicesOnly=view and view[3]==100000001 and view[4]==100000001
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local allTrack
 if full and (action=="live" or action=="ctcmap") then
  local remaining
  allTrack,remaining=rails(pc,pos,scene,1000,view,px,py)
  if remaining and remaining>0 then
   write("state.tsv",row(ticket,scene,"READ",w:GetFullName(),math.floor((os.clock()-start)*1000),px,py,remaining).."\nEND\n")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   return
  end
 end
 local guarded=action=="retoggle" or action=="reaspect"
 local speed,trainKey=nil,nil
 local trainX,trainY
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if guarded or devicesOnly or original.wave then
  pcall(function()
   local driver=pawn
   if name(driver:GetClass())~="TS2DefaultDriverPawn_C" then
    driver=(FindAllOf("TS2DefaultDriverPawn_C") or {})[1]
   end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   if not valid(driver) then return end
   local seat=driver:GetAttachedSeatComponent()
   if not valid(seat) then return end
   local owner=seat:GetOwner()
   if not valid(owner) then return end
   local vehicle=owner.RailVehicleViewComponent:GetRailVehicleComponent()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   if not valid(vehicle) or vehicle:IsDerailed() then return end
   speed=math.abs(vehicle:GetForwardsVelocity())
   trainKey=key(vehicle)
   if original.wave and pos then
    local v=owner:K2_GetActorLocation()
    trainX,trainY=px+v.X-pos.X,py+v.Y-pos.Y
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   end
  end)
 end
 if guarded then
  local token,value=arg:match("^([A-F0-9]+)%-(%w+)$")
  assert(token and token==trainKey and speed and speed<=0.03,"train not stopped or changed")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  arg=value
  action=action=="retoggle" and "toggle" or "aspect"
 end
 local ctc=action=="ctc" or action=="ctcmap"
 if ctc then action="scan" devicesOnly=true end
 local quick=action=="live"
 local radius=tonumber(arg) or 0
 local function far(o)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if trainX and pos then
   local q=o:K2_GetActorLocation()
   if math.abs(px+q.X-pos.X-trainX)<150000 and math.abs(py+q.Y-pos.Y-trainY)<150000 then return false end
  end
  if quick and view then
   local v=o:K2_GetActorLocation()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   return math.abs(v.X-pos.X+px-view[1])>view[3] or math.abs(v.Y-pos.Y+py-view[2])>view[4]
  end
  return quick and radius>0 and o:GetDistanceTo(pc:K2_GetPawn())>100*(radius+2)
 end
 if quick then action="scan" end
 assert(action=="scan" or scene==world,"world changed")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if action=="wave" then
  if arg=="1" then original.wave={items={}} else original.wave=nil end
  write("state.tsv",row(ticket,scene,"SENT",w:GetFullName()).."\nEND\n")
  return
 end
 if action=="gate" then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  assert(crossings(pawn,id,arg))
  write("state.tsv",row(ticket,scene,"SENT",w:GetFullName()).."\nEND\n")
  return
 end
 aspectMap=aspectMap or enums("ESignalAspectClass")
 lockMap=lockMap or enums("EJunctionLeverLockState")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local info={w:GetFullName(),aspectMap.err or "",lockMap.err or ""}
 local signals,points,bykey,models,seen={},{},{},{},{}
 local function note(s) if #info<14 then info[#info+1]=s end end
 local function signal(p)
  if not valid(p) then return end
  local sid=str(p.SignalId)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if sid=="" or sid=="None" or sid:lower()=="disabled" then return end
  local full=p:GetFullName()
  if full:find("Default__") or full:find("Archetype") then return end
  local cls=name(p:GetClass())
  local out={}
  p:GetSignalAspect(out,false)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local lamp=out.SignalAspect
  local mode,tag=aspect(lamp)
  local index=p:GetSignalAssignedRouteIndex()
  local count=p:GetRouteCount()
  local k=key(p)
  local entry={obj=p,key=k,id=sid,display=safe(function() return str(p.SignalDisplayID) end,""),mode=mode,tag=tag,cls=cls,index=index,count=count,lamp=lamp}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  pcall(function()
   local r=p:GetOwner()
   if valid(r) and not p.bBidirectional then
    entry.link=table.concat({gid(r.RibbonGuid),p.Location,p:GetDirectionOnRibbon()},",")
   end
  end)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  signals[#signals+1]=entry bykey[k]=entry
  seen[sid]=(seen[sid] or 0)+1
  if allowed[mode] then
   models[cls]=models[cls] or {}
   models[cls][mode]=models[cls][mode] or {}
   models[cls][mode][tag]=lamp
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
  if #signals<=3 then note(row(full,sid,mode,tag,index,count)) end
 end
 local function point(p)
  if not valid(p) then return end
  local owner=p:GetOwner()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if not valid(owner) or far(owner) then return end
  local k=key(p)
  local lock=p:IsJunctionLocked()
  local status=lockMap[lock] or tostring(lock)
  if p:IsTransitioningState() then status="Moving" end
  local o={key=k,obj=p,id=name(owner).."/"..tostring(p.bManualLever),lock=status,index=p:GetJunctionState(),count=p:GetJunctionStateCount()}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  o.link=safe(function() return gid(p.JunctionReference.JunctionReference) end,"")
  points[#points+1]=o bykey[k]=o
 end
 local function gather(class,fn)
  local list=FindAllOf(class) or {}
  info[#info+1]=class.."="..#list
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local first=true
  for _,p in ipairs(list) do
   local ok,err=pcall(fn,p)
   if not ok and first then note(err) first=false end
  end
 end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if action=="bulkstep" then
  -- Resolve a single object below, never keep live UObject handles in the queue.
 elseif action=="aspect" or action=="manual" or action=="restore" then
  for _,p in ipairs(FindAllOf("NetworkSignalProperty") or {}) do
   if key(p)==id then signal(p) break end
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 elseif not quick and action~="toggle" then gather("NetworkSignalProperty",signal) end
 if action=="scan" or action=="toggle" then gather("JunctionLeverComponent",point) end
 local function locate(o,t)
  t.dist=safe(function() return math.floor(o:GetDistanceTo(pawn)/100) end,-1)
  if pos then
   pcall(function()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    local v=o:K2_GetActorLocation()
    t.px=math.floor(v.X-pos.X+0.5) t.py=math.floor(v.Y-pos.Y+0.5)
    t.x=math.floor((v.X-pos.X)/100+0.5)
    t.y=math.floor((v.Y-pos.Y)/100+0.5)
   end)
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 end
 if action=="scan" then gather("NetworkSignalComponent",function(c)
  local out={}
  if not far(c:GetOwner()) and c:GetSignalModel(out) then
   if quick and not bykey[key(out.SignalModel)] then signal(out.SignalModel) end
   local t=bykey[key(out.SignalModel)]
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   if t then locate(c:GetOwner(),t) t.actor=name(c:GetOwner():GetClass()) t.visual=aspect(c:GetSignalAspect()) end
  end
 end) end
 local lines={}
 local state="READ"
 if ctc and not w:GetFullName():find("FrontendLevel",1,true) then
  gather("RailVehicleComponent",function(v)
   if not valid(v) or v.bVehicleIsInVault then return end
   local q=v:GetPosition()
   if not q or not q.X or not q.Y then return end
   lines[#lines+1]=row("V",key(v),math.floor(q.X),math.floor(q.Y),v:GetForwardsVelocity(),v:GetFormationLength())
  end)
  for _,t in ipairs(signals) do
   if t.index and t.index>=0 then
    local out={}
    local ok,res=pcall(function() return t.obj:GetSignalAssignedRouteOccupationCount(out) end)
    if ok and res and type(out.OccupationCount)=="number" then
     lines[#lines+1]=row("O",t.key,out.OccupationCount)
    end
   end
  end
 end
 local target=bykey[id]
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local map=w:GetFullName()
 local function supported(t)
  return (t.cls=="CH_Signal_Model_C" and map:find("/BerninaLine/",1,true))
   or (t.cls=="JP_SignalModel_C" and map:find("/TadamiLine/",1,true))
   or t.cls=="MTNSignalModel_C" or t.cls=="MTNSignalModel_CCP_C"
   or t.tag:match("^DE_Asp_") or t.tag:match("^DRA_Asp_")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 end
 local function learn(t)
  if supported(t) or not valid(t.lamp) then return end
  local path=t.lamp:GetFullName():match("^BlueprintGeneratedClass (/[^:]+)$")
  if not path then return end
  local dir=path:match("^(.+/)")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if not dir then return end
  local file=root.."auto-aspects.tsv"
  local db=original.fixed and original.autoAspects
  local function remember(k,v)
   if original.fixed[k] then return end
   if db[k]==nil then db[k]=v elseif db[k]~=v then db[k]=false end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
  if not db then
   db={} original.autoAspects=db original.fixed={}
   local f=io.open(file,"rb")
   if f then
    for line in f:lines() do
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
     local route,cls,m,v=line:match("^([^\t]+)\t([^\t]+)\t(!?%w+)\t(/[^\t:]+)$")
     if route==map and v:match("^(.+/)") then
      local mode=m:gsub("^!","")
      local k=cls.."|"..v:match("^(.+/)")..mode
      if allowed[mode] then
       if mode~=m then db[k]=v original.fixed[k]=true else remember(k,v) end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      end
     end
    end
    f:close()
   end
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  t.autoKey=t.cls.."|"..dir
  if not allowed[t.mode] or original[t.key] or (original.bulkSaved and original.bulkSaved[t.key]) then return end
  local k=t.autoKey..t.mode
  if original.fixed[k] or db[k]==false or db[k]==path then return end
  remember(k,path)
  local f=io.open(file,"ab")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if f then f:write(row(map,t.cls,t.mode,path).."\n") f:close() else original.autoError=true end
 end
 for _,t in ipairs(signals) do learn(t) end
 local function confirmed(t,c)
  local out={}
  t.obj:GetSignalAspect(out,false)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  return valid(out.SignalAspect) and out.SignalAspect:GetFullName()==c:GetFullName()
 end
 local function saveConfirmed(t,c,manual,verified)
  if not t.autoKey or (not verified and not confirmed(t,c)) then return end
  local m=aspect(c)
  local path=c:GetFullName():match("^BlueprintGeneratedClass (/.+)$")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if not path or not allowed[m] then return end
  local k=t.autoKey..m
  if original.autoAspects[k]==path and not manual then return end
  original.autoAspects[k]=path
  if manual then original.fixed[k]=true end
  local f=io.open(root.."auto-aspects.tsv","ab")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if f then f:write(row(map,t.cls,manual and "!"..m or m,path).."\n") f:close() else original.autoError=true end
 end
 local function probe(t)
  local prefix=t.autoKey:match("|(.+)$")
  local stem=t.tag:gsub("_C$","")
  local names={}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local function add(n) if n~=stem then names[#names+1]=n end end
  if stem:match("[012]$") then
   for i=0,2 do add(stem:sub(1,-2)..i) end
  else
   for _,word in ipairs({"Stop","Clear","Caution","Approach"}) do
    if stem:sub(-#word):lower()==word:lower() then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
     for _,v in ipairs({"Stop","Clear","Caution","Approach"}) do
      if stem:sub(-#word)==word:lower() then v=v:lower() end
      if stem:sub(-#word)==word:upper() then v=v:upper() end
      add(stem:sub(1,-#word-1)..v)
     end
    end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   end
  end
  for _,n in ipairs(names) do
   local path=prefix..n.."."..n.."_C"
   if not original.tried[t.cls..path] then
    original.tried[t.cls..path]=true
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    local c=StaticFindObject(path)
    if valid(c) and c:GetFullName()=="BlueprintGeneratedClass "..path then
     local m=aspect(c)
     if allowed[m] and original.autoAspects[t.autoKey..m]==nil and confirmed(t,t.lamp) then
      local old=t.lamp
      local ok,hit=pcall(function() t.obj:SetSignalAspect(c) return confirmed(t,c) end)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      t.obj:SetSignalAspect(old)
      if not confirmed(t,old) then original.pauseProbe=true return true end
      if ok and hit then saveConfirmed(t,c,false,true) end
      return true
     end
    end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   end
  end
 end
 if not ctc and probeReady and action=="scan" and not original.pauseProbe and not original.wave and (not original.batch or original.batch.n>=#original.batch.items) then
  original.tried=original.tried or {}
  original.checked=original.checked or {}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  for _,t in ipairs(signals) do
   if t.autoKey and t.actor and not original[t.key] and not original.checked[t.autoKey..t.tag] then
    if probe(t) then break end
    original.checked[t.autoKey..t.tag]=true
   end
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 end
 local function resolve(t,m)
  if t.autoKey then
   local path=original.autoAspects[t.autoKey..m]
   if path and path:match("^/[%w_./%-]+$") then
    local c=StaticFindObject(path)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if valid(c) and c:GetFullName()=="BlueprintGeneratedClass "..path and aspect(c)==m then return c end
   end
   return nil
  end
  if t.cls=="CH_Signal_Model_C" and w:GetFullName():find("/BerninaLine/",1,true) then
   if not t.tag:match("^Asp_Hp%d+_C$") then return nil end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   local n=({Stop="Asp_Hp0",Clear="Asp_Hp1",Approach="Asp_Hp2"})[m]
   if not n then return nil end
   local c=StaticFindObject("/BerninaLine/RailNetwork/Signals/Aspects/"..n.."."..n.."_C")
   if valid(c) and aspect(c)==m then return c end
   return nil
  end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if t.cls=="JP_SignalModel_C" and w:GetFullName():find("/TadamiLine/",1,true) then
   local n=({Stop="JP_Asp_R_Stop",Clear="JP_Asp_G_Clear",Approach="JP_Asp_Y_Caution"})[m]
   if not n or not t.tag:match("^JP_Asp_[RGY]+_") then return nil end
   local c=StaticFindObject("/TadamiLine/RailNetwork/Signals/Model/Aspects/"..n.."."..n.."_C")
   if valid(c) and aspect(c)==m then return c end
   return nil
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
  if t.cls=="MTNSignalModel_C" or t.cls=="MTNSignalModel_CCP_C" then
   local ccp=t.cls=="MTNSignalModel_CCP_C"
   if ccp and m=="Stop" then return nil end
   local folder=ccp and "CCP" or m
   local id="MTNAsp_"..m..(ccp and "_CCP" or "")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   local a=StaticFindObject("/Morristown/RailNetwork/Signals/Aspects/"..folder.."/"..id.."."..id.."_C")
   if aspect(a)==m then return a end
   return nil
  end
  local prefix=t.tag:match("^(DE_Asp_)") or t.tag:match("^(DRA_Asp_)")
  if prefix then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   local root=prefix=="DE_Asp_" and "EuropeanContentPack" or
    (w:GetFullName():find("/Bahnstrecke_LeipzigDresden/",1,true) and "Bahnstrecke_LeipzigDresden" or "DresdenRiesa")
   local n=prefix..({Stop="Hp0",Clear="Hp1",Approach="Ks2"})[m]
   local a=StaticFindObject("/"..root.."/RailNetwork/Signals/Aspects/"..n.."."..n.."_C")
   if valid(a) and aspect(a)==m then return a end
   return nil
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
  local group=models[t.cls] and models[t.cls][m]
  if not group then return nil end
  local tag,v=next(group)
  if tag and not next(group,tag) then return v end
 end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local memo={}
 local function pick(t,m)
  local k=(t.autoKey or t.cls).."/"..t.tag.."/"..m
  if memo[k]==nil then memo[k]=resolve(t,m) or false end
  return memo[k] or nil
 end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if not ctc and action=="scan" and original.wave and trainX and trainKey then
  local a=original.wave
  if a.train~=trainKey then a.train=trainKey a.x=trainX a.y=trainY a.dx=nil a.items={} end
  local dx,dy=trainX-a.x,trainY-a.y
  local step=math.sqrt(dx*dx+dy*dy)
  if step>=100 then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   a.x=trainX a.y=trainY
   if step>15000 then a.dx=nil a.items={} else a.dx=dx/step a.dy=dy/step end
  end
  local reach=math.min(1200,math.max(450,(speed or 0)*15))
  for _,t in ipairs(signals) do
   if t.px and valid(t.lamp) then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    local x,y=(px+t.px-trainX)/100,(py+t.py-trainY)/100
    local dist=math.sqrt(x*x+y*y)
    local along=a.dx and x*a.dx+y*a.dy or dist
    local side=a.dx and math.abs(x*a.dy-y*a.dx) or 0
    local o=a.items[t.key]
    if o and (o.sid~=t.id or dist>1500) then a.items[t.key]=nil o=nil end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    if not o and dist<reach and along>=0 and side<12+along*.23 and (a.dx or dist<100) then
     o={sid=t.id,min=dist} a.items[t.key]=o
    end
    if o then
     o.min=math.min(o.min,dist)
     if o.passed and along>35 and dist>50 then o.passed=nil o.min=dist end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
     if not o.passed and along< -15 and dist>o.min+10 and o.min<35 then o.passed=true end
     local m=o.passed and "Stop" or along> -20 and "Clear" or nil
     if m and t.mode~=m and (not o.passed or dist<120) then
      local c=pick(t,m)
      if valid(c) then
       if not original[t.key] then original[t.key]={sid=t.id,path=t.lamp:GetFullName():match("^%S+ (.+)$")} end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
       t.obj:SetSignalAspect(c)
       if confirmed(t,c) then t.lamp=c t.mode,t.tag=aspect(c) end
      end
     end
    end
   end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
 end
 if action=="bulkstart" or action=="bulkstep" then
  local job=original.batch
  original.bulkSaved=original.bulkSaved or {}
  local saved=original.bulkSaved
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local function path(c) return valid(c) and c:GetFullName():match("^%S+ (.+)$") or nil end
  if action=="bulkstart" then
   assert(arg=="green" or arg=="undo","bad batch")
   job={token=ticket,mode=arg,items={},n=0,skip=0,fail=0,ok=0}
   original.batch=job
   if arg=="undo" then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    for k,o in pairs(saved) do job.items[#job.items+1]={key=k,sid=o.sid,full=o.full,path=o.path} end
   else
    -- Freeze distances once, independent of the WebUI viewport.
    if valid(pawn) then
     gather("NetworkSignalComponent",function(c)
      local out={}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      if not c:GetSignalModel(out) or not valid(out.SignalModel) then return end
      local t=bykey[key(out.SignalModel)]
      if not t or t.mode=="Clear" then return end
      local owner=c:GetOwner()
      if not valid(owner) then return end
      local distance=owner:GetDistanceTo(pawn)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      if distance>=0 and distance<(t.range or math.huge) then t.range=distance end
     end)
    end
    table.sort(signals,function(a,b)
     local x,y=a.range or math.huge,b.range or math.huge
     if x==y then return a.key<b.key end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
     return x<y
    end)
    for _,t in ipairs(signals) do
     if t.mode=="Clear" then job.skip=job.skip+1
     else
      local ok,dest=pcall(function() return path(pick(t,"Clear")) end)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      if ok and dest and path(t.lamp) then
       job.items[#job.items+1]={key=t.key,sid=t.id,full=t.obj:GetFullName(),path=dest}
      else job.fail=job.fail+1 end
     end
    end
   end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  else
   assert(job and job.token==id and tonumber(arg)==job.n+1 and job.n<#job.items,"batch changed")
   job.n=job.n+1
   local a=job.items[job.n]
   local ok,result=pcall(function()
    for _,obj in ipairs(FindAllOf("NetworkSignalProperty") or {}) do
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
     if valid(obj) and key(obj)==a.key then
      if obj:GetFullName()~=a.full or str(obj.SignalId)~=a.sid then return end
      local out={}
      obj:GetSignalAspect(out,false)
      local old=path(out.SignalAspect)
      if not old then return end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      local dest=StaticFindObject(a.path)
      if not valid(dest) then return end
      if job.mode=="green" then
       if aspect(out.SignalAspect)=="Clear" then return "skip" end
       if aspect(dest)~="Clear" then return end
       local prior=saved[a.key]
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
       if not prior or prior.full~=a.full or prior.sid~=a.sid then
        saved[a.key]={sid=a.sid,full=a.full,path=old}
       end
      elseif not saved[a.key] then return end
      if old~=a.path then obj:SetSignalAspect(dest) end
      local check={}
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
      obj:GetSignalAspect(check,false)
      if path(check.SignalAspect)~=a.path then return end
      if job.mode=="undo" then saved[a.key]=nil end
      return "ok"
     end
    end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   end)
   local status=ok and result or "fail"
   job[status]=job[status]+1
  end
  local left=0
  for _ in pairs(saved) do left=left+1 end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  write("state.tsv",row(ticket,scene,"READ",w:GetFullName(),0).."\n"..row("B",job.token,job.n,#job.items,job.ok,job.skip,job.fail,left).."\nEND\n")
  return
 end
 if action~="scan" then
  assert(target and valid(target.obj),"target no longer present")
  local t=target
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  local p=t.obj
  if action=="toggle" then
   assert(t.lock=="JunctionLeverUnlocked" and t.count>=2 and t.count<=4 and t.index==tonumber(arg),"point unavailable")
   p:ToggleJunctionState(true)
   state="SENT"
  else
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   assert(not t.lock,"not a signal")
   if action=="route" then
    assert(seen[t.id]==1,"route requires a unique signal")
    local i=tonumber(arg)
    assert(i and i%1==0 and i>=0 and i<t.count,"route out of bounds")
    assert(t.id:match("^[A-Za-z0-9_%-]+$"),"unsupported signal ID")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    H.GetKismetSystemLibrary():ExecuteConsoleCommand(pc,"ts2.signals.SetRoute "..t.id.." "..i,pc)
    state="SENT"
   elseif action=="aspect" or action=="manual" then
    assert(valid(t.lamp),"invalid aspect")
    local c
    if action=="manual" then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
     assert(#arg<=96 and arg:match("^[A-Za-z][A-Za-z0-9_]*$"),"灯色名称无效")
     local dir=t.lamp:GetFullName():match("^BlueprintGeneratedClass (/[^:]+/)[^/]+$")
     assert(dir,"无法确定当前灯色目录")
     c=StaticFindObject(dir..arg.."."..arg.."_C")
     assert(valid(c),"当前灯色目录中未找到已加载的资源")
     assert(c:GetFullName():match("^BlueprintGeneratedClass ") and allowed[aspect(c)],"无法确认灯色类型")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    else
     assert(allowed[arg],"invalid aspect")
     c=pick(t,arg)
    end
    assert(valid(c),"no unique matching aspect")
    if not original[id] then original[id]={sid=t.id,path=t.lamp:GetFullName():match("^%S+ (.+)$")} end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    p:SetSignalAspect(c)
    if action=="manual" then saveConfirmed(t,c,true) end
    state="SENT"
   elseif action=="restore" then
    local o=original[id]
    assert(o and o.sid==t.id and o.path,"no saved aspect")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
    local c=StaticFindObject(o.path)
    assert(valid(c),"aspect unloaded")
    p:SetSignalAspect(c)
    original[id]=nil
    state="SENT"
   else error("unsupported action") end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
 end
 if state=="SENT" then write("state.tsv",row(ticket,scene,state,w:GetFullName()).."\nEND\n") return end
 for _,t in ipairs(signals) do
  local choices=""
  if valid(t.lamp) then
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   for _,v in ipairs({"Stop","Approach","Clear"}) do if pick(t,v) then choices=choices..v.."," end end
   if original[t.key] then choices=choices.."restore," end
  end
  lines[#lines+1]=row("S",t.key,t.id,t.mode,t.index,t.count,t.tag,choices,t.display,t.dist or -1,t.actor or "",t.visual or "",t.x or "",t.y or "",t.px or "",t.py or "",t.link or "",t.autoKey and (original.autoError and "volatile" or "auto") or "",t.cls,t.autoKey and map or "")
 end
 for _,t in ipairs(points) do
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  locate(t.obj:GetOwner(),t)
  lines[#lines+1]=row("J",t.key,t.id,t.lock,t.index,t.count,"","","",t.dist,"","",t.x or "",t.y or "",t.px or "",t.py or "",t.link or "")
 end
 local gates=safe(function() return crossings(pawn) end,"")
 if #gates>0 then lines[#lines+1]=gates end
 local ok,track,remaining=true,allTrack,0
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if not full and not devicesOnly then ok,track,remaining=pcall(rails,pc,pos,scene,quick and radius or 0,view,px,py) end
 if ok and track and #track>0 then lines[#lines+1]=track end
 if not ok then info[#info+1]=tostring(track) end
 if not quick or not ok then write("inspect.txt",table.concat(info,"\n")) end
 write("state.tsv",row(ticket,scene,state,w:GetFullName(),math.floor((os.clock()-start)*1000),px,py,remaining or 0,speed or "",trainKey or "",original.wave and 1 or 0).."\n"..table.concat(lines,"\n").."\nEND\n")
end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558

-- A short-lived fast channel only accepts reads. Controls stay on the original queue.
local function startReads()
 if original.pump then return end
 local prev=read("fast.txt")
 local untilTime=os.time()+6
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local waiting=false
 LoopAsync(1,function()
  if waiting then return false end
  if os.time()>untilTime then original.pump=nil return true end
  local req=read("fast.txt")
  if req==prev or req=="" then return false end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  prev=req
  local prefix=req:match("^(.-) V[AF] %-?%d+ %-?%d+ %d+ %d+$") or req
  if not (prefix:match("^%d+ live 0 %d+ 0$") or prefix:match("^%d+ scan 0 0 0$")) then return false end
  waiting=true untilTime=os.time()+6
  ExecuteInGameThread(function()
   local ok,err=pcall(handle,req)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
   if not ok then pcall(write,"state.tsv",row(req:match("^%d+"),"0","ERROR",err).."\nEND\n") end
   waiting=false
  end)
  return false
 end)
 original.pump=true
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
end
return function(msg)
 if msg:match("^%d+ live 1 ") or msg:match("^%d+ scan 1 ") then pcall(startReads) end
 handle(msg)
end
