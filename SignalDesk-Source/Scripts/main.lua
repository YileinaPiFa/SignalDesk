-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
-- SignalDesk / TSW6. Work only on the game thread, in response to short-lived local requests.
-- Resolve from the Lua chunk first. Some hosts only expose a chunk name.
local function modRoot()
 local source = debug and debug.getinfo and debug.getinfo(1,"S").source or ""
 local path = source:gsub("^@",""):gsub("\\","/")
 local base = path:match("^(.-)Scripts/main%.lua$")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 for _,dir in ipairs({base or false, "ue4ss/Mods/SignalDesk/", "Mods/SignalDesk/",
    "WindowsNoEditor/TS2Prototype/Binaries/Win64/ue4ss/Mods/SignalDesk/",
    "TS2Prototype/Binaries/Win64/ue4ss/Mods/SignalDesk/"}) do
  if dir then
   local file = io.open(dir.."Scripts/driver.lua","rb")
   if file then file:close(); return dir end
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  end
 end
 error("SignalDesk: cannot locate Scripts/driver.lua")
end
local root = modRoot()
local H=require("UEHelpers")
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
local function read(file)
 local f=io.open(root..file,"rb")
 if not f then return "" end
 local b=f:read(384) or "" f:close() return b
end
local function write(file,data)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local f=assert(io.open(root..file,"wb")) f:write(data) f:close()
end
local function safe(fn,alt)
 local ok,v=pcall(fn)
 if ok and v~=nil then return v end
 return alt
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
end
local function valid(x) return x and x:IsValid() end
local function name(o) return o:GetFName():ToString() end
local function str(v) if type(v)=="string" then return v end return v:ToString() end
local function clean(v) return (tostring(v):gsub("[%c]"," ")) end
local function row(...)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local t={...} for i,v in ipairs(t) do t[i]=clean(v) end
 return table.concat(t,"\t")
end
local last=read("request.txt")
local saved={}
local function handle(msg)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 local chunk=assert(loadfile(root.."Scripts/driver.lua","t"))
 chunk(saved,root)(msg)
end
local busy=false
write("ready.txt",tostring(os.time()))
LoopAsync(300,function()
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
 if busy then return false end
 local msg=read("request.txt")
 if msg=="" or last==msg then return false end
 last=msg busy=true
 ExecuteInGameThread(function()
  local ok,err=pcall(handle,msg)
-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
  if not ok then pcall(write,"state.tsv",row(msg:match("^%d+") or "0","0","ERROR",err).."\nEND\n") end
  busy=false
 end)
 return false
end)

-- 本程序完全免费，如果你花钱购买请立刻退款举报，官方QQ群1819902558
-- Start the game-bound local panel service once at mod initialization.
local win = root:gsub("/","\\")
if not win:find('[%%!^"%c]') then
 os.execute('start "" /b "'..win..'runtime\\pythonw.exe" "'..win..'WebUI\\desk.py" --silent')
end
