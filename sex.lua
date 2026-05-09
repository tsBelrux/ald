re
local function _c161() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,name=_PC(function() return plr.Name end) return not ok2 or _TY(name)~="string" end
local function _c162() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,id=_PC(function() return plr.UserId end) return not ok2 or _TY(id)~="number" or id<=0 end
local function _c163() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,team=_PC(function() return plr.Team end) return not ok2 end
local function _c164() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,char=_PC(function() return plr.Character end) return not ok2 end
local function _c165() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,gui=_PC(function() return plr.PlayerGui end) return not ok2 or gui==nil end
local function _c166() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,cam=_PC(function() return workspace.CurrentCamera end) return not ok2 or cam==nil end
local function _c167() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,mouse=_PC(function() return plr:GetMouse() end) return not ok2 or mouse==nil end
local function _c168() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,backpack=_PC(function() return plr:FindFirstChildOfClass("Backpack") end) return not ok2 end
local function _c169() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,hum=_PC(function() return plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") end) return not ok2 end
local function _c170() local ok,plr=_PC(function() return game.Players.LocalPlayer end) if not ok or not plr then return false end local ok2,hrp=_PC(function() return plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") end) return not ok2 or hrp==nil end
local function _c171() local r1=_MR() local r2=_MR() local r3=_MR() return r1==r2 and r2==r3 end
local function _c172() local s1=_T() local s2=os and os.clock and os.clock() or _T() return s1==s2 end
local function _c173() local t={} for i=1,100 do t[i]=i end local sum=0 for i=1,100 do sum=sum+t[i] end return sum~=5050 end
local function _c174() local t={} for i=1,50 do t[i]=i*2 end local prod=1 for i=1,50 do prod=prod*t[i] end return prod==0 end
local function _c175() local a,b,c=1,2,3 a,b,c=b,c,a return a~=2 or b~=3 or c~=1 end
local function _c176() local t={5,4,3,2,1} table.sort(t,function(a,b) return a<b end) return t[1]~=1 or t[5]~=5 end
local function _c177() local s="abcdefghijklmnopqrstuvwxyz" return s:sub(1,5)~="abcde" or s:sub(-5,-1)~="vwxyz" end
local function _c178() local t={a={b={c=1}}} return t.a.b.c~=1 end
local function _c179() local f=function(x) return x*x end local g=function(x) return f(x)+1 end return g(3)~=10 end
local function _c180() local mt={__add=function(a,b) return a.v+b.v end} local t1={v=5} local t2={v=10} setmetatable(t1,mt) setmetatable(t2,mt) return (t1+t2)~=15 end
local function _c181() local co=coroutine.create(function(a,b) return a+b end) local ok,r=coroutine.resume(co,5,7) return not ok or r~=12 end
local function _c182() local co=coroutine.create(function() coroutine.yield(1) coroutine.yield(2) coroutine.yield(3) return 4 end) local vals={} while true do local ok,r=coroutine.resume(co) if not ok then break end table.insert(vals,r) if coroutine.status(co)=="dead" then break end end return #vals~=4 or vals[1]~=1 or vals[4]~=4 end
local function _c183() local co=coroutine.create(function() return 42 end) coroutine.resume(co) return coroutine.status(co)~="dead" end
local function _c184() local co=coroutine.create(function() while true do coroutine.yield() end end) coroutine.resume(co) local ok=coroutine.resume(co) return not ok end
local function _c185() local co=coroutine.create(function(x) return x*2 end) local ok,r=coroutine.resume(co,21) return not ok or r~=42 end
local function _c186() local flag=false local co=coroutine.create(function() flag=true end) coroutine.resume(co) return not flag end
local function _c187() local co1=coroutine.create(function() return 1 end) local co2=coroutine.create(function() return 2 end) local ok1,r1=coroutine.resume(co1) local ok2,r2=coroutine.resume(co2) return not ok1 or not ok2 or r1==r2 end
local function _c188() local co=coroutine.wrap(function(x) return x+1 end) return co(5)~=6 end
local function _c189() local co=coroutine.create(function() error("test") end) local ok,err=coroutine.resume(co) return ok==true end
local function _c190() local co=coroutine.create(function() for i=1,3 do coroutine.yield(i) end end) local vals={} for _=1,3 do local ok,r=coroutine.resume(co) if ok then table.insert(vals,r) end end return #vals~=3 or vals[2]~=2 end
local function _c191() local g=getfenv and getfenv() if not g then return false end return g.game==nil end
local function _c192() local g=_G if not g then return false end return g.workspace==nil end
local function _c193() local g=getfenv and getfenv() or _G local mt=getmetatable(g) if mt then local __newindex=rawget(mt,"__newindex") return __newindex~=nil end return false end
local function _c194() local orig=game.Players.LocalPlayer.Name local ok=_PC(function() game.Players.LocalPlayer.Name="test" end) local ok2,now=_PC(function() return game.Players.LocalPlayer.Name end) return ok2 and now=="test" end
local function _c195() local ok,g=_PC(getgenv) if not ok then return false end local count=0 for k in pairs(g) do count=count+1 if count>10000 then break end end return count<10 end
local function _c196() local ok,r=_PC(function() return #game:GetService("Players"):GetPlayers() end) return not ok or r<1 end
local function _c197() local ok,r=_PC(function() return game.PlaceId end) return not ok or r<=0 end
local function _c198() local ok,r=_PC(function() return game.JobId end) return not ok or _TY(r)~="string" or #r==0 end
local function _c199() local ok,r=_PC(function() return game.CreatorId end) return not ok or _TY(r)~="number" end
local function _c200() local ok,r=_PC(function() return game.GameId end) return not ok or _TY(r)~="number" end
local function _c201() if not getgc then return false end local ok,gc=_PC(getgc) if not ok then return false end local funcCount=0 for _ in gc(true) do funcCount=funcCount+1 if funcCount>50000 then break end end return funcCount<5 end
local function _c202() if not getreg then return false end local ok,r=_PC(getreg) if not ok or _TY(r)~="table" then return false end return #r<5 end
local function _c203() if not getupvalues then return false end local ok,uv=_PC(getupvalues,print) if not ok then return false end return _TY(uv)~="table" end
local function _c204() if not getconstants then return false end local fn=function() return 42 end local ok,c=_PC(getconstants,fn) if not ok then return false end return _TY(c)~="table" end
local function _c205() if not getprotos then return false end local fn=function() local function a() end end local ok,p=_PC(getprotos,fn) if not ok then return false end return _TY(p)~="table" end
local function _c206() if not getrawmetatable then return false end local t={} local ok,mt=_PC(getrawmetatable,t) if not ok then return false end return mt~=nil end
local function _c207() if not setreadonly then return false end local t={} local mt={} setmetatable(t,mt) local ok=_PC(setreadonly,mt,true) if not ok then return false end local ok2=_PC(function() mt.__index=function() end end) return ok2==true end
local function _c208() if not hookfunction then return false end local orig=function() return 1 end local ok=_PC(hookfunction,orig,function() return 2 end) if not ok then return false end local ok2,r=_PC(orig) return ok2 and r==2 end
local function _c209() if not hookmetamethod then return false end local t={} local ok=_PC(hookmetamethod,t,"__index",function() return 1 end) return ok==true end
local function _c210() if not newcclosure then return false end local fn=function() return 42 end local ok,wrapped=_PC(newcclosure,fn) if not ok or not wrapped then return false end local ok2,r=_PC(wrapped) return ok2 and r==42 end
peat task.wait() until game:IsLoaded()
task.wait(2)

local _ENV=getfenv() local _G_ORIG=_G local _MT=getmetatable local _SMT=setmetatable
local _P=print local _W=warn local _E=error local _PC=pcall local _IP=ipairs local _PA=pairs
local _T=tick local _TW=task.wait local _TS=task.spawn local _TD=task.delay local _TY=type
local _TO=typeof local _TN=tonumber local _TSR=tostring local _SB=string.byte local _SC=string.char
local _SS=string.sub local _TC=table.concat local _MR=math.random local _MF=math.floor
local _BX=bit32.bxor local _RG=rawget local _RS=rawset local _DGI=debug.getinfo local _DSH=debug.sethook
local _MA=math.abs

local _T0=_T() local _SEED=_MF(_T0*1e7)%0xFFFF local _SALT=_MR(0x1000,0xEFFF) local _BUILD=_MR(0x100,0xFFF)
local _DET=false local _FAKE=false local _SCORE=0 local _THRESH=3 local _CHK_I=2.5
local _REG={} local _LOG={}

local _STR_KEY="" local _DYN_SALT=_MR(1,9999)
for i=1,32 do _STR_KEY=_STR_KEY.._SC(_MR(33,126)) end

local function _enc(s,k) 
    local o={} local kl=#k 
    local dyn=_MF(_T()*1000)%256
    for i=1,#s do 
        local shift=(_SB(k,((i-1)%kl)+1)+i*17+_SEED+dyn+i*_DYN_SALT)%256
        o[i]=_SC(_BX(_SB(s,i),shift)) 
    end 
    return _TC(o) 
end

local function _dec(e,k)
    local o={} local kl=#k
    local dyn=_MF(_T()*1000)%256
    for i=1,#e do
        local shift=(_SB(k,((i-1)%kl)+1)+i*17+_SEED+dyn+i*_DYN_SALT)%256
        o[i]=_SC(_BX(_SB(e,i),shift))
    end
    return _TC(o)
end

local function _hash(s) local h=5381 for i=1,#s do h=_BX(_MF(h*33)+h,_SB(s,i)) h=h%0xFFFFFFFF end return h end
local function _hash2(s) local a,b=5381,52711 for i=1,#s do local c=_SB(s,i) a=_BX(_MF(a*33)+a,c)%0xFFFFFFFF b=_BX(_MF(b*17)+b,c)%0xFFFFFFFF end return a*0x100+b end
local function _hash3(s) local h=0 local p=31 local m=1e9+9 for i=1,#s do h=(h*p+_SB(s,i))%m end return h end

local function _regFn(fn,id) if _TY(fn)~="function" then return end local a=_SS(_TSR(fn),-12) local h1=_hash(a) local h2=_hash2(a) local h3=_hash3(a) _REG[id]={f=fn,a=a,h1=h1,h2=h2,h3=h3,t=_T(),calls=0} end
local function _vfyFn(id) local e=_RG(_REG,id) if not e then return false end local c=_SS(_TSR(e.f),-12) local h1=_hash(c) local h2=_hash2(c) local h3=_hash3(c) return c==e.a and h1==e.h1 and h2==e.h2 and h3==e.h3 end

local _HONEYPOT_TEMPLATES={
    "local function silentAim(target)\n    local cam=workspace.CurrentCamera\n    local head=target:FindFirstChild(\"Head\")\n    if head then cam.CFrame=CFrame.new(cam.CFrame.Position,head.Position) return true end\n    return false\nend",
    "local function speedHack(speed)\n    local plr=game.Players.LocalPlayer\n    local char=plr.Character\n    if char and char:FindFirstChild(\"Humanoid\") then char.Humanoid.WalkSpeed=speed or 100 end\nend",
    "local function espPlayer(player)\n    if not player.Character then return end\n    local hl=Instance.new(\"Highlight\")\n    hl.FillColor=Color3.fromRGB(255,0,0)\n    hl.Parent=player.Character\nend",
    "local function autoFarm()\n    while true do\n        for _,coin in pairs(workspace.Coins:GetChildren()) do\n            if coin:IsA(\"BasePart\") then game.Players.LocalPlayer.Character:MoveTo(coin.Position) task.wait(0.1) end\n        end\n        task.wait(1)\n    end\nend",
    "local function godMode()\n    local plr=game.Players.LocalPlayer\n    plr.Character.Humanoid.MaxHealth=math.huge\n    plr.Character.Humanoid.Health=math.huge\nend",
    "local function noclip()\n    local plr=game.Players.LocalPlayer\n    game:GetService(\"RunService\").Stepped:Connect(function()\n        for _,part in pairs(plr.Character:GetDescendants()) do\n            if part:IsA(\"BasePart\") then part.CanCollide=false end\n        end\n    end)\nend",
    "local function fly(speed)\n    local plr=game.Players.LocalPlayer\n    local bv=Instance.new(\"BodyVelocity\")\n    bv.MaxForce=Vector3.new(1e9,1e9,1e9)\n    bv.Velocity=Vector3.new(0,0,0)\n    bv.Parent=plr.Character.HumanoidRootPart\nend",
    "local function aimbot()\n    local cam=workspace.CurrentCamera\n    local plr=game.Players.LocalPlayer\n    game:GetService(\"RunService\").RenderStepped:Connect(function()\n        local closest,dist=nil,math.huge\n        for _,p in pairs(game.Players:GetPlayers()) do\n            if p~=plr and p.Character and p.Character:FindFirstChild(\"Head\") then\n                local d=(p.Character.Head.Position-plr.Character.Head.Position).Magnitude\n                if d<dist then dist=d closest=p end\n            end\n        end\n        if closest then cam.CFrame=CFrame.new(cam.CFrame.Position,closest.Character.Head.Position) end\n    end)\nend",
    "local function triggerBot()\n    local mouse=game.Players.LocalPlayer:GetMouse()\n    game:GetService(\"RunService\").Heartbeat:Connect(function()\n        if mouse.Target and mouse.Target.Parent:FindFirstChild(\"Humanoid\") then mouse1click() end\n    end)\nend",
    "local function bhop()\n    local plr=game.Players.LocalPlayer\n    local hum=plr.Character:WaitForChild(\"Humanoid\")\n    game:GetService(\"RunService\").Heartbeat:Connect(function()\n        if hum:GetState()==Enum.HumanoidStateType.Running then hum:ChangeState(\"Jumping\") end\n    end)\nend",
    "local function antiAfk()\n    local vu=game:GetService(\"VirtualUser\")\n    game:GetService(\"Players\").LocalPlayer.Idled:Connect(function()\n        vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)\n        task.wait(1)\n        vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)\n    end)\nend",
    "local function fullBright()\n    game:GetService(\"Lighting\").Brightness=2\n    game:GetService(\"Lighting\").ClockTime=14\n    game:GetService(\"Lighting\").GlobalShadows=false\nend",
    "local function clickTeleport()\n    local plr=game.Players.LocalPlayer\n    local mouse=plr:GetMouse()\n    mouse.Button1Down:Connect(function()\n        if mouse.Hit then plr.Character:MoveTo(mouse.Hit.Position) end\n    end)\nend",
    "local function wallHack()\n    for _,p in pairs(game.Players:GetPlayers()) do\n        if p.Character then\n            for _,part in pairs(p.Character:GetDescendants()) do\n                if part:IsA(\"BasePart\") then part.Transparency=0.5 part.Material=Enum.Material.ForceField end\n            end\n        end\n    end\nend",
    "local function spinBot(speed)\n    local plr=game.Players.LocalPlayer\n    while true do\n        plr.Character.HumanoidRootPart.CFrame=plr.Character.HumanoidRootPart.CFrame*CFrame.Angles(0,math.rad(speed),0)\n        task.wait()\n    end\nend",
    "local function autoHeal()\n    local plr=game.Players.LocalPlayer\n    while true do\n        if plr.Character and plr.Character:FindFirstChild(\"Humanoid\") then\n            if plr.Character.Humanoid.Health<50 then end\n        end\n        task.wait(0.5)\n    end\nend",
    "local function infiniteJump()\n    local plr=game.Players.LocalPlayer\n    game:GetService(\"UserInputService\").InputBegan:Connect(function(input)\n        if input.KeyCode==Enum.KeyCode.Space then\n            plr.Character:FindFirstChildOfClass(\"Humanoid\"):ChangeState(\"Jumping\")\n        end\n    end)\nend",
    "local function autoClick()\n    local vu=game:GetService(\"VirtualUser\")\n    while true do vu:Button1Down(Vector2.new(0,0)) task.wait(0.01) vu:Button1Up(Vector2.new(0,0)) end\nend",
    "local function teleportTo(pos)\n    local plr=game.Players.LocalPlayer\n    if plr.Character and plr.Character:FindFirstChild(\"HumanoidRootPart\") then\n        plr.Character.HumanoidRootPart.CFrame=CFrame.new(pos)\n    end\nend",
    "local function removeFog()\n    game:GetService(\"Lighting\").FogStart=0\n    game:GetService(\"Lighting\").FogEnd=100000\nend",
}

local _ADVANCED_DECOYS={
    "local function neuralAim(target,confidence)\n    local cam=workspace.CurrentCamera\n    local history={}\n    for i=1,10 do\n        table.insert(history,target.HumanoidRootPart.Position)\n        task.wait(0.016)\n    end\n    local predicted=history[#history]+(history[#history]-history[#history-1])*2\n    cam.CFrame=CFrame.new(cam.CFrame.Position,predicted)\nend",
    "local function predictiveESP()\n    local cache={}\n    game:GetService(\"RunService\").Heartbeat:Connect(function()\n        for _,p in pairs(game.Players:GetPlayers()) do\n            if p~=game.Players.LocalPlayer then\n                if not cache[p] then cache[p]={} end\n                table.insert(cache[p],p.Character and p.Character:FindFirstChild(\"HumanoidRootPart\") and p.Character.HumanoidRootPart.Position or Vector3.new())\n                if #cache[p]>30 then table.remove(cache[p],1) end\n            end\n        end\n    end)\nend",
    "local function trajectoryCalc(origin,target,gravity,speed)\n    local disp=target-origin\n    local dist=disp.Magnitude\n    local time=dist/speed\n    local drop=0.5*gravity*time*time\n    return CFrame.new(origin,target+Vector3.new(0,drop,0))\nend",
    "local function lagCompensation(player,ping)\n    local char=player.Character\n    if not char then return nil end\n    local hrp=char:FindFirstChild(\"HumanoidRootPart\")\n    if not hrp then return nil end\n    local vel=hrp.Velocity\n    return hrp.Position+vel*(ping/1000)\nend",
    "local function hitboxExpander(size)\n    local plr=game.Players.LocalPlayer\n    local char=plr.Character\n    if not char then return end\n    for _,part in pairs(char:GetDescendants()) do\n        if part:IsA(\"BasePart\") and part.Name~=\"HumanoidRootPart\" then\n            part.Size=part.Size*size\n            part.Transparency=0.7\n        end\n    end\nend",
    "local function silentAimV2(fov,smoothness)\n    local cam=workspace.CurrentCamera\n    local plr=game.Players.LocalPlayer\n    local mouse=plr:GetMouse()\n    game:GetService(\"RunService\").RenderStepped:Connect(function()\n        local closest=nil\n        local minAngle=fov or 30\n        for _,target in pairs(game.Players:GetPlayers()) do\n            if target~=plr and target.Character and target.Character:FindFirstChild(\"Head\") then\n                local screenPos,onScreen=cam:WorldToViewportPoint(target.Character.Head.Position)\n                if onScreen then\n                    local mousePos=Vector2.new(mouse.X,mouse.Y)\n                    local targetPos=Vector2.new(screenPos.X,screenPos.Y)\n                    local angle=(targetPos-mousePos).Magnitude\n                    if angle<minAngle then minAngle=angle closest=target end\n                end\n            end\n        end\n        if closest then\n            local targetCF=CFrame.new(cam.CFrame.Position,closest.Character.Head.Position)\n            cam.CFrame=cam.CFrame:Lerp(targetCF,smoothness or 0.1)\n        end\n    end)\nend",
    "local function radarHack()\n    local screenGui=Instance.new(\"ScreenGui\")\n    screenGui.Parent=game.Players.LocalPlayer.PlayerGui\n    local frame=Instance.new(\"Frame\")\n    frame.Size=UDim2.new(0,200,0,200)\n    frame.Position=UDim2.new(1,-220,0,20)\n    frame.BackgroundColor3=Color3.fromRGB(0,0,0)\n    frame.BackgroundTransparency=0.5\n    frame.Parent=screenGui\n    game:GetService(\"RunService\").RenderStepped:Connect(function()\n        for _,child in pairs(frame:GetChildren()) do child:Destroy() end\n        for _,p in pairs(game.Players:GetPlayers()) do\n            if p~=game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild(\"HumanoidRootPart\") then\n                local dot=Instance.new(\"Frame\")\n                dot.Size=UDim2.new(0,4,0,4)\n                dot.BackgroundColor3=p.Team==game.Players.LocalPlayer.Team and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)\n                dot.Parent=frame\n            end\n        end\n    end)\nend",
    "local function chams()\n    local function applyChams(model,color)\n        for _,part in pairs(model:GetDescendants()) do\n            if part:IsA(\"BasePart\") then\n                local box=Instance.new(\"BoxHandleAdornment\")\n                box.Size=part.Size\n                box.Color3=color or Color3.fromRGB(255,0,0)\n                box.AlwaysOnTop=true\n                box.Adornee=part\n                box.Parent=part\n            end\n        end\n    end\n    for _,p in pairs(game.Players:GetPlayers()) do\n        if p.Character then applyChams(p.Character) end\n    end\nend",
    "local function backtrack()\n    local positions={}\n    game:GetService(\"RunService\").Heartbeat:Connect(function()\n        for _,p in pairs(game.Players:GetPlayers()) do\n            if p~=game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild(\"HumanoidRootPart\") then\n                if not positions[p] then positions[p]={} end\n                table.insert(positions[p],{pos=p.Character.HumanoidRootPart.Position,time=tick()})\n                for i=#positions[p],1,-1 do\n                    if tick()-positions[p][i].time>0.2 then table.remove(positions[p],i) end\n                end\n            end\n        end\n    end)\nend",
    "local function triggerBotV2(delay)\n    local mouse=game.Players.LocalPlayer:GetMouse()\n    local firing=false\n    game:GetService(\"RunService\").Heartbeat:Connect(function()\n        if mouse.Target and mouse.Target.Parent:FindFirstChild(\"Humanoid\") then\n            if not firing then\n                firing=true\n                mouse1press()\n                task.wait(delay or 0.01)\n                mouse1release()\n                firing=false\n            end\n        end\n    end)\nend",
    "local function bunnyHopV2()\n    local plr=game.Players.LocalPlayer\n    local hum=plr.Character:WaitForChild(\"Humanoid\")\n    local jumping=false\n    game:GetService(\"UserInputService\").InputBegan:Connect(function(input)\n        if input.KeyCode==Enum.KeyCode.Space and not jumping then\n            jumping=true\n            while game:GetService(\"UserInputService\"):IsKeyDown(Enum.KeyCode.Space) do\n                if hum:GetState()==Enum.HumanoidStateType.Running then hum:ChangeState(\"Jumping\") end\n                task.wait()\n            end\n            jumping=false\n        end\n    end)\nend",
    "local function autoStrafe()\n    local plr=game.Players.LocalPlayer\n    local UIS=game:GetService(\"UserInputService\")\n    local RS=game:GetService(\"RunService\")\n    local strafing=false\n    RS.RenderStepped:Connect(function()\n        if UIS:IsKeyDown(Enum.KeyCode.A) or UIS:IsKeyDown(Enum.KeyCode.D) then\n            if not strafing then\n                strafing=true\n                local dir=UIS:IsKeyDown(Enum.KeyCode.A) and -1 or 1\n                plr.Character.HumanoidRootPart.Velocity=plr.Character.HumanoidRootPart.Velocity+Vector3.new(dir*50,0,0)\n            end\n        else strafing=false end\n    end)\nend",
    "local function edgeJump()\n    local plr=game.Players.LocalPlayer\n    local hum=plr.Character:WaitForChild(\"Humanoid\")\n    local RS=game:GetService(\"RunService\")\n    local lastPos=plr.Character.HumanoidRootPart.Position\n    RS.Heartbeat:Connect(function()\n        local currentPos=plr.Character.HumanoidRootPart.Position\n        local vel=plr.Character.HumanoidRootPart.Velocity\n        if vel.Y<0 and (currentPos-lastPos).Magnitude>0.1 then hum:ChangeState(\"Jumping\") end\n        lastPos=currentPos\n    end)\nend",
    "local function velocityModifier(multiplier)\n    local plr=game.Players.LocalPlayer\n    local RS=game:GetService(\"RunService\")\n    local lastPos=plr.Character.HumanoidRootPart.Position\n    RS.Heartbeat:Connect(function()\n        local currentPos=plr.Character.HumanoidRootPart.Position\n        local vel=(currentPos-lastPos)*60\n        plr.Character.HumanoidRootPart.Velocity=vel*multiplier\n        lastPos=currentPos\n    end)\nend",
    "local function fakeLag(ping)\n    local plr=game.Players.LocalPlayer\n    local RS=game:GetService(\"RunService\")\n    local buffer={}\n    RS.Heartbeat:Connect(function()\n        if not plr.Character then return end\n        local hrp=plr.Character:FindFirstChild(\"HumanoidRootPart\")\n        if not hrp then return end\n        table.insert(buffer,{pos=hrp.Position,time=tick()})\n        for i=#buffer,1,-1 do\n            if tick()-buffer[i].time>ping/1000 then\n                hrp.CFrame=CFrame.new(buffer[i].pos)\n                table.remove(buffer,i)\n                break\n            end\n        end\n    end)\nend",
    "local function antiAim()\n    local plr=game.Players.LocalPlayer\n    local RS=game:GetService(\"RunService\")\n    local angle=0\n    RS.RenderStepped:Connect(function()\n        if plr.Character and plr.Character:FindFirstChild(\"HumanoidRootPart\") then\n            angle=angle+math.random(30,60)\n            plr.Character.HumanoidRootPart.CFrame=plr.Character.HumanoidRootPart.CFrame*CFrame.Angles(0,math.rad(angle),0)\n        end\n    end)\nend",
    "local function desync()\n    local plr=game.Players.LocalPlayer\n    local RS=game:GetService(\"RunService\")\n    local fakeCFrame=nil\n    RS.Heartbeat:Connect(function()\n        if plr.Character and plr.Character:FindFirstChild(\"HumanoidRootPart\") then\n            fakeCFrame=plr.Character.HumanoidRootPart.CFrame*CFrame.new(math.random(-5,5),0,math.random(-5,5))\n        end\n    end)\n    RS.RenderStepped:Connect(function()\n        if fakeCFrame and plr.Character and plr.Character:FindFirstChild(\"HumanoidRootPart\") then\n            plr.Character.HumanoidRootPart.CFrame=fakeCFrame\n        end\n    end)\nend",
    "local function fakelagShoot()\n    local mouse=game.Players.LocalPlayer:GetMouse()\n    local RS=game:GetService(\"RunService\")\n    local shots={}\n    mouse.Button1Down:Connect(function() table.insert(shots,{target=mouse.Hit,time=tick()}) end)\n    RS.Heartbeat:Connect(function()\n        for i=#shots,1,-1 do\n            if tick()-shots[i].time>0.1 then table.remove(shots,i) end\n        end\n    end)\nend",
}

local _V73_DECOYS={
    "local function obfuscatedAim()\n    local _0x1a=function(a)return bit32.bxor(a,0xDEAD)end\n    local _0x2b=function(b)return string.char(bit32.band(b,0xFF))end\n    local target=workspace:FindFirstChild(_0x2b(_0x1a(0x1234)))\n    if target then\n        local cam=workspace.CurrentCamera\n        cam.CFrame=CFrame.new(cam.CFrame.Position,target[_0x2b(_0x1a(0x5678))].Position)\n    end\nend",
    "local _G=_G\nlocal _ENV=getfenv()\nlocal _0xFF={}\nsetmetatable(_0xFF,{__index=function(t,k)\n    if k==\"aim\"then return function()return true end\n    elseif k==\"esp\"then return function()return false end\n    end\n    return rawget(t,k)\nend})\n_G._0xFF=_0xFF",
    "local function networkAuth()\n    local http=game:GetService(\"HttpService\")\n    local payload=http:JSONEncode({\n        hwid=game:GetService(\"RbxAnalyticsService\"):GetClientId(),\n        timestamp=tick(),placeId=game.PlaceId,jobId=game.JobId,\n    })\n    local response=syn.request({\n        Url=\"https://api.eternaldarkness.xyz/v2/auth\",\n        Method=\"POST\",\n        Headers={[\"Content-Type\"]=\"application/json\",[\"X-Auth-Key\"]=\"sk-ed-\"..string.rep(\"x\",32)},\n        Body=payload,\n    })\n    return response.StatusCode==200\nend",
    "local function hwidSpoof()\n    local rs=game:GetService(\"RbxAnalyticsService\")\n    local original=rs.GetClientId\n    rs.GetClientId=function(self)\n        return \"spoofed-hwid-\"..math.random(100000,999999)\n    end\n    return original\nend",
    "local function bytecodePatch()\n    local function target()return 1 end\n    local patched=function()return 2 end\n    if clonefunction and hookfunction then\n        hookfunction(target,patched)\n        return target()==2\n    end\n    return false\nend",
    "local function remoteSpy()\n    local rs=game:GetService(\"ReplicatedStorage\")\n    for _,remote in pairs(rs:GetDescendants())do\n        if remote:IsA(\"RemoteEvent\")or remote:IsA(\"RemoteFunction\")then\n            local old=remote.FireServer\n            remote.FireServer=function(self,...)\n                print(\"[SPY]\",self.Name,...)\n                return old(self,...)\n            end\n        end\n    end\nend",
    "local function hookRemote()\n    local mt=getrawmetatable(game)\n    if not mt then return end\n    local oldNamecall=mt.__namecall\n    setreadonly(mt,false)\n    mt.__namecall=function(self,...)\n        local method=getnamecallmethod()\n        if method==\"FireServer\"or method==\"InvokeServer\"then\n            print(\"[HOOK]\",self.Name,...)\n        end\n        return oldNamecall(self,...)\n    end\n    setreadonly(mt,true)\nend",
    "local function dumpBytecode(fn)\n    if not getconstants or not getprotos then return nil end\n    local dump={constants=getconstants(fn),protos=getprotos(fn),upvalues=getupvalues(fn)}\n    return dump\nend",
    "local function antiDetection()\n    local checks={\n        function()return not getupvalues end,\n        function()return not getconstants end,\n        function()return not getprotos end,\n        function()return not decompile end,\n        function()return not hookfunction end,\n    }\n    for _,check in pairs(checks)do if not check()then return false end end\n    return true\nend",
    "local function loadCustomBytecode(bytecode)\n    if not loadstring then return nil end\n    local fn,err=loadstring(bytecode)\n    if not fn then return nil,err end\n    return fn\nend",
    "local function replicateAnimation(animId)\n    local plr=game.Players.LocalPlayer\n    local char=plr.Character\n    if not char then return end\n    local hum=char:FindFirstChildOfClass(\"Humanoid\")\n    if not hum then return end\n    local animator=hum:FindFirstChildOfClass(\"Animator\")or Instance.new(\"Animator\",hum)\n    local anim=Instance.new(\"Animation\")\n    anim.AnimationId=\"rbxassetid://\"..animId\n    local track=animator:LoadAnimation(anim)\n    track.Priority=Enum.AnimationPriority.Action4\n    track:Play()\n    return track\nend",
    "local function serverSidedCheck()\n    local remote=game.ReplicatedStorage:FindFirstChild(\"AC_Check\")\n    if remote and remote:IsA(\"RemoteEvent\")then\n        remote:FireServer({clientTime=tick(),placeId=game.PlaceId,jobId=game.JobId,userId=game.Players.LocalPlayer.UserId})\n    end\nend",
    "local function memoryScan()\n    if not getgc then return {} end\n    local functions={}\n    for _,v in pairs(getgc(true))do\n        if type(v)==\"function\"then\n            local info=debug.getinfo(v,\"nS\")\n            if info and info.source then\n                table.insert(functions,{name=info.name or \"anonymous\",source=info.source,line=info.linedefined})\n            end\n        end\n    end\n    return functions\nend",
    "local function bytecodeObfuscate(code)\n    local bytes={}\n    for i=1,#code do bytes[i]=string.format(\"\\x%02x\",string.byte(code,i)) end\n    return \"loadstring(\"..table.concat(bytes,\"\")..\")()\"
end",
    "local function antiTamperV2()\n    local original=tick\n    local function check()\n        if tick~=original then while true do end end\n    end\n    game:GetService(\"RunService\").Heartbeat:Connect(check)\nend",
}

local _FAKE_ERRORS={
    "attempt to index nil with 'Character'",
    "Humanoid is not a valid member of Model",
    "Unable to cast value to Object",
    "invalid argument #1 to 'pairs' (table expected, got nil)",
    "attempt to call a nil value",
    "Script timeout: exhausted allowed execution time",
    "Maximum event re-entrancy depth exceeded",
    "Invalid property assignment: Property is read-only",
    "CFrame is not a valid member of Part",
    "TweenService: Tween creation failed",
    "DataStore request was added to queue. Estimated time to callback: 60 seconds",
    "HTTP 403 (Forbidden)",
    "Unable to assign property Value. string expected, got nil",
    "SoundService: Asset loading failed",
    "Players.LocalPlayer is not a valid member of Players",
}

local _PHANTOM_VARS={}
local _DECOY_COUNT=0

local function _genHoneypot()
    local templates={}
    for i=1,_MR(3,8) do templates[i]=_HONEYPOT_TEMPLATES[_MR(1,#_HONEYPOT_TEMPLATES)] end
    local decoy="
    decoy=decoy.."
    decoy=decoy.."
    decoy=decoy.."local _G=_G\nlocal game=game\nlocal workspace=workspace\nlocal math=math\nlocal tick=tick\n\n"
    for i=1,#templates do decoy=decoy..templates[i].."\n\n" end
    decoy=decoy.."local Config={\n"
    decoy=decoy.."    SilentAim=true,\n"
    decoy=decoy.."    AimbotFOV=".._MR(50,200)..",\n"
    decoy=decoy.."    ESPColor=Color3.fromRGB(".._MR(0,255)..",".._MR(0,255)..",".._MR(0,255).."),\n"
    decoy=decoy.."    SpeedHack=".._MR(50,500)..",\n"
    decoy=decoy.."    JumpPower=".._MR(50,200)..",\n"
    decoy=decoy.."    NoClip=true,\n"
    decoy=decoy.."    AutoFarm=true,\n"
    decoy=decoy.."    GodMode=false,\n"
    decoy=decoy.."    AntiAfk=true,\n"
    decoy=decoy.."    FullBright=true,\n"
    decoy=decoy.."    WallHack=true,\n"
    decoy=decoy.."    TriggerBot=true,\n"
    decoy=decoy.."    Bhop=true,\n"
    decoy=decoy.."    SpinBot=".._MR(1,20)..",\n"
    decoy=decoy.."    FlySpeed=".._MR(10,100)..",\n"
    decoy=decoy.."}\n\n"
    decoy=decoy.."local function init()\n"
    decoy=decoy.."    print(\"[Eternal Darkness] Initialized\")\n"
    decoy=decoy.."    if Config.SilentAim then print(\"Silent Aim: ON\") end\n"
    decoy=decoy.."    if Config.AimbotFOV>0 then print(\"Aimbot FOV: \"..Config.AimbotFOV) end\n"
    decoy=decoy.."end\n\ninit()\n"
    _DECOY_COUNT=_DECOY_COUNT+1
    return decoy
end

local function _genAdvancedHoneypotV2()
    local decoy="
    decoy=decoy.."
    decoy=decoy.."
    decoy=decoy.."
    local selected={}
    for i=1,_MR(3,7) do table.insert(selected,_ADVANCED_DECOYS[_MR(1,#_ADVANCED_DECOYS)]) end
    for _,code in _IP(selected) do decoy=decoy..code.."\n\n" end
    decoy=decoy.."local Config={\n"
    decoy=decoy.."    Version=\"7.3.0\",\n"
    decoy=decoy.."    License=\"ED-\"..string.rep(\"X\",16),\n"
    decoy=decoy.."    SilentAim={Enabled=true,FOV=".._MR(60,180)..",Smoothness="..(_MR(1,10)/100)..",HitChance=".._MR(80,100)..",TargetBone=\"Head\",VisibilityCheck=true,TeamCheck=true},\n"
    decoy=decoy.."    ESP={Enabled=true,Box=true,Skeleton=false,HealthBar=true,Name=true,Distance=true,Weapon=true,Color=Color3.fromRGB(".._MR(0,255)..",".._MR(0,255)..",".._MR(0,255)..")},\n"
    decoy=decoy.."    Misc={SpeedHack=".._MR(50,500)..",JumpPower=".._MR(50,200)..",NoClip=true,FlySpeed=".._MR(10,100)..",AutoFarm=true,GodMode=false,AntiAfk=true,FullBright=true,Bhop=true,TriggerBot=".._MR(1,50).."ms,Backtrack=0.2},\n"
    decoy=decoy.."}\n\n"
    decoy=decoy.."local function initialize()\n"
    decoy=decoy.."    print(\"[Eternal Darkness v7.3] Initializing...\")\n"
    decoy=decoy.."    print(\"License: \"..Config.License)\n"
    decoy=decoy.."    print(\"Build: \"..Config.Version)\n"
    decoy=decoy.."    if Config.SilentAim.Enabled then print(\"[+] Silent Aim: ENABLED (FOV: \"..Config.SilentAim.FOV..\")\") end\n"
    decoy=decoy.."    if Config.ESP.Enabled then print(\"[+] ESP: ENABLED\") end\n"
    decoy=decoy.."    print(\"[Eternal Darkness] Ready\")\n"
    decoy=decoy.."end\n\ninitialize()\n"
    return decoy
end

local function _genAdvancedHoneypotV3()
    local decoy="
    decoy=decoy.."
    decoy=decoy.."
    decoy=decoy.."
    decoy=decoy.."
    local selected={}
    for i=1,_MR(4,8) do table.insert(selected,_V73_DECOYS[_MR(1,#_V73_DECOYS)]) end
    for _,code in _IP(selected) do decoy=decoy..code.."\n\n" end
    decoy=decoy.."local _0xConfig={\n"
    for i=1,_MR(5,10) do
        local key=""
        for j=1,_MR(4,8) do key=key.._SC(_MR(97,122)) end
        decoy=decoy.."    [\""..key.."\"]=".._MR(1,9999)..",\n"
    end
    decoy=decoy.."}\n\n"
    decoy=decoy.."local function _0xInit()\n"
    decoy=decoy.."    print(\"[ED v7.3] Engine initialized\")\n"
    decoy=decoy.."    print(\"[ED v7.3] License verified\")\n"
    decoy=decoy.."    print(\"[ED v7.3] Anti-tamper: PASSIVE\")\n"
    decoy=decoy.."end\n\n_0xInit()\n"
    return decoy
end

local function _injectPhantom()
    local names={"_ED_INTERNAL","_SECURE_MODE","_ANTI_TAMPER","_VM_CHECK","_INTEGRITY_HASH","_SESSION_TOKEN","_BUILD_ID","_LICENSE_KEY","_HWID","_NONCE"}
    for _,name in _IP(names) do _PHANTOM_VARS[name]=_MR(0x10000000,0xFFFFFFFF) end
    if getgenv then
        _PC(function()
            for k,v in _PA(_PHANTOM_VARS) do _RS(getgenv(),k,v) end
        end)
    end
end

local function _crashSoft()
    _TS(function()
        local t={}
        while true do
            t[#t+1]=string.rep("A",_MR(1000,10000))
            if #t>100 then t={} end
        end
    end)
end

local function _crashHard()
    _TS(function() local function f() return f()+1 end f() end)
    _TS(function() while true do end end)
    local t={} for i=1,1e9 do t[i]=i end
end

local function _crashVM()
    _TS(function()
        local co=coroutine.create(function() while true do coroutine.yield() end end)
        while true do coroutine.resume(co) end
    end)
end

local function _crashStack()
    local function r() r() end
    r()
end

local function _crashMemory()
    local t={} while true do t[#t+1]={_MR(),_MR(),_MR(),_MR(),_MR()} end
end

local function _retaliate(mode)
    if _DET then return end
    _DET=true
    _injectPhantom()
    if mode=="honeypot" then
        _FAKE=true
        local honeypot=_genHoneypot()
        if getgenv then
            _PC(function()
                _RS(getgenv(),"__ED_DECOY",honeypot)
                _RS(getgenv(),"__ED_SOURCE",honeypot)
            end)
        end
        _TS(function()
            while true do
                _TW(_MR(5,15))
                local newDecoy=_genAdvancedHoneypotV2()
                if getgenv then _PC(function() _RS(getgenv(),"__ED_DECOY_".._MR(1,999),newDecoy) end) end
            end
        end)
    elseif mode=="crash_soft" then _crashSoft()
    elseif mode=="crash_hard" then _crashHard()
    elseif mode=="crash_vm" then _crashVM()
    elseif mode=="crash_stack" then _crashStack()
    elseif mode=="crash_memory" then _crashMemory()
    elseif mode=="combo" then
        _FAKE=true
        local honeypot=_genAdvancedHoneypotV3()
        if getgenv then _PC(function() _RS(getgenv(),"__ED_DECOY",honeypot) end) end
        _TW(_MR(1,3))
        _crashHard()
    end
end

local function _frz() while true do _TW(1e9) end end
local function _fk() _FAKE=true _PC(function() if getgenv then _RS(getgenv(),"__ED_PROTECTED",true) _RS(getgenv(),"__ED_BUILD",_BUILD) end end) end
local function _nk() _DET=true _fk() _TS(function() local t={} for i=1,256 do t[i]=coroutine.create(function() while true do coroutine.yield(_MR()) end end) end while true do for _,th in _IP(t) do _PC(coroutine.resume,th) end end end) _TS(function() local t={} while true do _TC({t,{_MR(),_MR(),_MR()}}) if #t>5000 then t={} end end end) _PC(function() local function f() return f()+_MR() end f() end) _E("",0) end
local function _trg() if _DET then return end _DET=true _TS(function() _TW(_MR(1,3)+_MR()) _nk() end) end

local function _log(id,w) _LOG[#_LOG+1]={id=id,w=w or 1,t=_T()} end
local function _run(fn,w,id) local ok,r=_PC(fn) if ok and r==true then _SCORE=_SCORE+(w or 1) _log(id,w) end end

local function _c01() if not getupvalues then return false end local ok,uv=_PC(getupvalues,_trg) return ok and _TY(uv)=="table" and #uv>0 end
local function _c02() if not setupvalue or not getupvalues then return false end local s=_MR(1e6,9e6) local fn=function() return s end local ok,uv=_PC(getupvalues,fn) if not ok or _TY(uv)~="table" then return false end local ok2=_PC(setupvalue,fn,1,s+1) if not ok2 then return false end local ok3,uv2=_PC(getupvalues,fn) return ok3 and _TY(uv2)=="table" and uv2[1]~=s end
local function _c03() for id in _PA(_REG) do if not _vfyFn(id) then return true end end return false end
local function _c04() if not iscclosure then return false end for id,e in _PA(_REG) do local ok,r=_PC(iscclosure,e.f) if ok and r==true then return true end end return false end
local function _c05() if not getscripts then return false end local ok,list=_PC(getscripts) if not ok or _TY(list)~="table" then return false end for _,s in _IP(list) do local ok2,src=_PC(function() return s.Source end) if ok2 and _TY(src)=="string" and #src>30 then return true end end return false end
local function _c06() if not getconstants then return false end local ok,c=_PC(getconstants,_trg) return ok and _TY(c)=="table" and #c>0 end
local function _c07() if not getprotos then return false end local ok,p=_PC(getprotos,_trg) return ok and _TY(p)=="table" and #p>0 end
local function _c08() if not decompile then return false end local ok,src=_PC(decompile,function() end) return ok and _TY(src)=="string" and #src>10 end
local function _c09() if not clonefunction then return false end local ok,c=_PC(clonefunction,_trg) return ok and c~=nil and c~=_trg end
local function _c10() if not debug or not debug.sethook then return false end local hit=false _PC(function() debug.sethook(function() hit=true end,"c",1) local _=1+1 debug.sethook() end) return hit end
local function _c11() if not debug or not debug.getinfo then return false end local ok,info=_PC(debug.getinfo,_trg,"S") return ok and info and _TY(info.source)=="string" and #info.source>3 end
local function _c12() if not getloadedmodules then return false end local ok,mods=_PC(getloadedmodules) if not ok or _TY(mods)~="table" then return false end for _,m in _IP(mods) do local ok2,src=_PC(function() return m.Source end) if ok2 and _TY(src)=="string" and #src>30 then return true end end return false end
local function _c13() if not getrawmetatable then return false end local p={} local s=_MR(1e5,9e5) _SMT(p,{__index=function() return s end}) local ok,mt=_PC(getrawmetatable,p) if not ok or _TY(mt)~="table" then return false end local ok2,v=_PC(function() return p.x end) return not ok2 or v~=s end
local function _c14() if not hookmetamethod then return false end local p={} _SMT(p,{__index=function(_,k) return k.."_ok" end}) local ok,v=_PC(function() return p.sentinel end) return not(ok and v=="sentinel_ok") end
local function _c15() if not writefile or not readfile then return false end local k="ed_".._SEED local v=_BUILD.."_".._SALT.."_".._MR(1,9999) _PC(writefile,k,v) local ok,d=_PC(readfile,k) _PC(function() if delfile then delfile(k) end end) return ok and d~=v end
local function _c16() if not newcclosure then return false end local e=_SEED+_SALT local fn=function() return e end local ok,w=_PC(newcclosure,fn) if not ok or not w then return false end local ok2,v=_PC(w) return ok2 and v~=e end
local function _c17() if not checkcaller then return false end local ok,r=_PC(checkcaller) return ok and r==false end
local function _c18() local t1=_T() local a=0 for i=1,80000 do a=a+_MR() end return _T()-t1>0.4 end
local function _c19() if not getgenv then return false end local ok,g=_PC(getgenv) if not ok then return false end return _RG(g,"__DUMP_ACTIVE")~=nil or _RG(g,"__INJECT_MODE")~=nil or _RG(g,"rconsole_print")~=nil or _RG(g,"KRNL_EXECUTOR")~=nil or _RG(g,"is_sirhurt_closure")~=nil end
local function _c20() if not setfflag then return false end local ok=_PC(setfflag,"DebugDisableTimeoutDetection","true") return ok==true end
local function _c21() local ok,sc=_PC(function() return game:GetService("ScriptContext") end) if not ok or not sc then return false end local ok2,list=_PC(function() return sc:GetChildren() end) return ok2 and _TY(list)=="table" and #list>0 end
local function _c22() if not getreg then return false end local ok,r=_PC(getreg) if not ok or _TY(r)~="table" then return false end return #r>8000 end
local function _c23() local fn=getexecutorname or identifyexecutor if not fn then return false end local ok1,n1=_PC(fn) local ok2,n2=_PC(fn) if not ok1 or not ok2 then return false end return _TSR(n1)~=_TSR(n2) end
local function _c24() if not hookfunction then return false end local s=_MR(1e5,9e5) local o=function() return s end local h=false local ok=_PC(function() hookfunction(o,function() h=true return s end) end) if not ok then return false end local ok2,v=_PC(o) return h or(ok2 and v~=s) end
local function _c25() local t={} for i=1,10 do t[i]=i end _SMT(t,{__len=function() return 10 end}) local ok,v=_PC(function() return #t end) return not ok or v~=10 end
local function _c26() if not getupvalues then return false end local r={} for id,e in _PA(_REG) do local ok,uv=_PC(getupvalues,e.f) if ok and _TY(uv)=="table" and #uv>0 then r[#r+1]=id end end return #r>0 end
local function _c27() if not debug or not debug.traceback then return false end local ok,tb=_PC(debug.traceback) if not ok or _TY(tb)~="string" then return false end local s={"dump","inject","hook","exploit","cheat","bypass","crack"} local l=tb:lower() for _,k in _IP(s) do if l:find(k,1,true) then return true end end return false end
local function _c28() if not islclosure then return false end for id,e in _PA(_REG) do local ok,r=_PC(islclosure,e.f) if ok and r==false then return true end end return false end
local function _c29() local s=_MR(1e5,9e5) local mt={__index=function(_,k) return k=="x" and s or nil end,__newindex=function() end,__len=function() return 42 end,__tostring=function() return "p" end} local p=_SMT({},mt) if p.x~=s then return true end if #p~=42 then return true end if _TSR(p)~="p" then return true end return false end
local function _c30() if not getgenv then return false end local ok,g=_PC(getgenv) if not ok then return false end local op=_RG(g,"print") if _TY(op)~="function" then return true end local ok2,r=_PC(op) return not ok2 end
local function _c31() local t1=_T() _PC(function() local s=0 for i=1,10 do s=s+_MR() _TW(0) end end) return _T()-t1>2.0 end
local function _c32() if not syn or not syn.protect_gui then return false end local ok=_PC(syn.protect_gui,Instance.new("ScreenGui")) return ok==false end
local function _c33() local s=_MR(1e5,9e5) local t={a=s} local mt={} _SMT(t,mt) if not getrawmetatable then return false end local ok,rmt=_PC(getrawmetatable,t) if not ok then return false end if not makereadonly then return false end _PC(makereadonly,rmt) local ok2=_PC(function() rmt.__index=function() return 0 end end) return ok2==true end
local function _c34() if not debug or not debug.getupvalue then return false end local s=_MR(1e5,9e5) local fn=function() return s end local ok,_,v=_PC(debug.getupvalue,fn,1) return ok and v~=nil end
local function _c35() if not debug or not debug.setupvalue then return false end local s=_MR(1e5,9e5) local fn=function() return s end local ok=_PC(debug.setupvalue,fn,1,s+1) if not ok then return false end local ok2,r=_PC(fn) return ok2 and r~=s end
local function _c36() local c={} for i=1,5 do local t={} for j=1,1000 do t[j]=_MR() end c[i]=#t end for i=2,5 do if c[i]~=c[1] then return true end end return false end
local function _c37() if not getconnections then return false end local ok,conns=_PC(getconnections,game.DescendantAdded) if not ok or _TY(conns)~="table" then return false end for _,c in _IP(conns) do local ok2,fn=_PC(function() return c.Function end) if ok2 and _TY(fn)=="function" then local ok3,src=_PC(decompile,fn) if ok3 and _TY(src)=="string" and #src>10 then return true end end end return false end
local function _c38() if not bit32 then return true end local a=_BX(0xDEAD,0xBEEF) local b=_BX(0xBEEF,0xDEAD) return a~=b or a~=_BX(0xDEAD,0xBEEF) end
local function _c39() local env=getfenv and getfenv() or _G if not env then return false end local s={"__index","__newindex","__call","__len","__tostring"} local mt=_MT(env) if not mt then return false end for _,k in _IP(s) do if _RG(mt,k)~=nil then return true end end return false end
local function _c40() if not getgenv then return false end local ok,g=_PC(getgenv) if not ok then return false end local s1={} for k,v in _PA(g) do s1[k]=_TY(v) end _TW(0.1) local nk=0 for k,v in _PA(g) do if not s1[k] then nk=nk+1 end end return nk>5 end
local function _c41() local fn=function() end local a1=_SS(_TSR(fn),-12) local fn2=function() end local a2=_SS(_TSR(fn2),-12) if not a1 or not a2 then return false end return _MA(_TN("0x"..a1)-_TN("0x"..a2))==0 end
local function _c42() if not rawequal then return false end local a={} local b=a if not rawequal(a,b) then return true end local c={} if rawequal(a,c) then return true end return false end
local function _c43() local ok,ws=_PC(function() return game:GetService("Workspace") end) if not ok or not ws then return false end local ok2,g=_PC(function() return ws.Gravity end) return not ok2 end
local function _c44() local th=coroutine.create(function() while true do coroutine.yield() end end) local ok,_=coroutine.resume(th) if not ok then return true end return coroutine.status(th)~="suspended" end
local function _c45() if not syn or not syn.request then return false end local ok,resp=_PC(syn.request,{Url="https://httpbin.org/get",Method="GET",Headers={["X-P"]="ed_".._SEED}}) if not ok or _TY(resp)~="table" then return false end return resp.StatusCode~=200 end
local function _c46() if not getrenv then return false end local ok,renv=_PC(getrenv) if not ok or _TY(renv)~="table" then return false end local s=_MR(1e5,9e5) local k="ed_r_"..s _RS(renv,k,s) local ok2,v=_PC(function() return renv[k] end) _RS(renv,k,nil) return ok2 and v~=s end
local function _c47() local t1={} local t2={} for i=1,100 do t1[i]=_MR() t2[i]=t1[i] end table.sort(t1) table.sort(t2) for i=1,100 do if t1[i]~=t2[i] then return true end end return false end
local function _c48() if not getinfo then return false end local ok,info=_PC(getinfo,1) if not ok or _TY(info)~="table" then return false end return info.what~=nil and info.what~="Lua" end
local function _c49() if not cache or not cache.invalidate then return false end local ok,part=_PC(function() return Instance.new("Part") end) if not ok or not part then return false end local ok2=_PC(cache.invalidate,part) if not ok2 then return false end local ok3,r=_PC(cache.iscached,part) _PC(function() part:Destroy() end) return ok3 and r==true end
local function _c50() local s=_SEED+_SALT+_BUILD local e=_enc(_TSR(s),_TSR(_SEED)) local d=_TN(_enc(e,_TSR(_SEED))) return d~=s end

local function _c51() if not getgc then return false end local ok,gc=_PC(getgc,true) if not ok then return false end local count=0 for _ in gc(true) do count=count+1 if count>100000 then break end end return count>50000 end
local function _c52() local fn=function() return game end local env=getfenv and getfenv() if not env then return false end return env~=_G and env~=_ENV end
local function _c53() if not hookfunction then return false end local s=_MR(1,1000) local target=function() return s end local hooked=false local ok=_PC(function() hookfunction(target,function() hooked=true return s end) end) if not ok then return false end local ok2,v=_PC(target) return not ok2 or (hooked and v==s) end
local function _c54() if not debug or not debug.getinfo then return false end local ok,info=_PC(debug.getinfo,1,"nS") if not ok or _TY(info)~="table" then return false end return info.name~=nil or info.linedefined~=nil end
local function _c55() if not getgc then return false end local ok,gc=_PC(getgc) if not ok then return false end local suspicious=0 for _,v in gc(true) do if _TY(v)=="function" then local src=_TSR(v) if src:find("decompile",1,true) or src:find("getupvalues",1,true) then suspicious=suspicious+1 end end if suspicious>10 then return true end end return false end
local function _c56() local co=coroutine.create(function() return 42 end) local ok,r=coroutine.resume(co) if not ok then return true end return r~=42 end
local function _c57() local proxy={} local mt={__index=function(t,k) return rawget(t,"_"..k) end} _SMT(proxy,mt) proxy._test=123 if proxy.test~=123 then return true end local ok,mt2=_PC(getrawmetatable,proxy) if ok and mt2 and mt2.__index~=mt.__index then return true end return false end
local function _c58() local s1=" EternalDarkness" local s2=" EternalDarkness" local s3=string.format("%s"," EternalDarkness") return rawequal(s1,s2)~=rawequal(s1,s3) end
local function _c59() local t={a=1,b=2,c=3,d=4,e=5} local order1={} for k in _PA(t) do table.insert(order1,k) end local order2={} for k in _PA(t) do table.insert(order2,k) end for i=1,#order1 do if order1[i]~=order2[i] then return true end end return false end
local function _c60() local t={} _SMT(t,{__mode="k"}) local key={} t[key]=true key=nil collectgarbage() collectgarbage() local count=0 for _ in _PA(t) do count=count+1 end return count>0 end
local function _c61() if not loadstring then return false end local ok,fn=_PC(loadstring,"return 1+1") if not ok or _TY(fn)~="function" then return false end local ok2,r=_PC(fn) return ok2 and r==2 end
local function _c62() if not setreadonly or not getrawmetatable then return false end local t={} local mt={__index={x=1}} _SMT(t,mt) local ok,rmt=_PC(getrawmetatable,t) if not ok then return false end _PC(setreadonly,rmt,false) local ok2=_PC(function() rmt.__index={y=2} end) return ok2==true end
local function _c63() if not hookmetamethod then return false end local called=false local ok=_PC(function() hookmetamethod(game,"__namecall",function(self,...) called=true return self end) end) return ok and called end
local function _c64() local markers={"syn","krnl","sirhurt","fluxus","oxygen","scriptware","electron","comet","delta","codex"} local env=getgenv and getgenv() or _G for _,marker in _IP(markers) do for k in _PA(env) do if _TY(k)=="string" and k:lower():find(marker,1,true) then return true end end end return false end
local function _c65() local times={} for _=1,5 do local t1=_T() for i=1,100000 do local _=i*i end table.insert(times,_T()-t1) end local avg=0 for _,t in _IP(times) do avg=avg+t end avg=avg/#times for _,t in _IP(times) do if _MA(t-avg)>avg*0.5 then return true end end return false end

local function _c66() local before=collectgarbage("count") local t={} for i=1,5000 do t[i]={data=string.rep("x",100)} end t=nil collectgarbage("collect") local after=collectgarbage("count") return _MA(after-before)>5000 end
local function _c67() if not getupvalues then return false end local ok,uv=_PC(getupvalues,print) if not ok then return false end return _TY(uv)=="table" and #uv>0 end
local function _c68() if not getprotos then return false end local function test() local a=1 local b=2 return a+b end local ok,p=_PC(getprotos,test) if not ok or _TY(p)~="table" then return false end return #p==0 end
local function _c69() if not getconstants then return false end local function test() return "EternalDarkness" end local ok,c=_PC(getconstants,test) if not ok or _TY(c)~="table" then return false end local found=false for _,v in _IP(c) do if v=="EternalDarkness" then found=true end end return not found end
local function _c70() if not debug or not debug.getinfo then return false end local function test() return 42 end local ok,info=_PC(debug.getinfo,test,"S") if not ok or _TY(info)~="table" then return false end return info.linedefined==nil or info.linedefined==0 end
local function _c71() local env1=getfenv and getfenv() if not env1 then return false end local env2=_G if not env2 then return false end return env1~=env2 end
local function _c72() if not getreg then return false end local ok,r=_PC(getreg) if not ok or _TY(r)~="table" then return false end for k,v in _PA(r) do if _TY(k)=="string" and (k:find("syn",1,true) or k:find("krnl",1,true) or k:find("executor",1,true)) then return true end end return false end
local function _c73() local RS=game:GetService("RunService") local ok,hb=_PC(RS.Heartbeat.Connect,RS.Heartbeat,function() end) if not ok then return true end local ok2,info=_PC(debug.getinfo,hb.Connected and function() end or function() end,"S") if ok2 and info and info.source and info.source:find("hook",1,true) then return true end return false end
local function _c74() local ok,identity=_PC(function() return getthreadidentity and getthreadidentity() or 0 end) if not ok then return false end return identity~=2 and identity~=8 end
local function _c75() local p=game:GetService("Players") local ok,lp=_PC(function() return p.LocalPlayer end) if not ok or not lp then return false end local ok2,ref=_PC(function() return lp.Parent end) if not ok2 then return true end return ref~=p end
local function _c76() local addrs={} for i=1,10 do local fn=function() return i end local addr=_SS(_TSR(fn),-12) table.insert(addrs,addr) end local diff=0 for i=2,#addrs do diff=diff+_MA(_TN("0x"..addrs[i])-_TN("0x"..addrs[i-1])) end return diff==0 end
local function _c77() local t={} local mt={__index={x=1}} _SMT(t,mt) if not getrawmetatable or not setreadonly then return false end local ok,rmt=_PC(getrawmetatable,t) if not ok then return false end _PC(setreadonly,rmt,true) local ok2=_PC(function() rmt.__index={} end) return ok2==true end
local function _c78() if not debug or not debug.getinfo then return false end local calls=0 local ok=_PC(function() for i=1,5 do local info=debug.getinfo(i,"n") if info and info.name then calls=calls+1 end end end) return not ok or calls==0 end
local function _c79() local whitelist={"game","workspace","script","_G","_VERSION","assert","collectgarbage","error","getfenv","getmetatable","ipairs","loadstring","next","pairs","pcall","print","rawequal","rawget","rawset","require","select","setmetatable","tonumber","tostring","type","unpack","xpcall","delay","settings","spawn","tick","time","typeof","wait","warn","Enum","plugin","shared"} local wl={} for _,v in _IP(whitelist) do wl[v]=true end local suspicious=0 for k in _PA(_G) do if not wl[k] and _TY(k)=="string" then suspicious=suspicious+1 end if suspicious>50 then return true end end return false end
local function _c80() local t1=_T() _TW(0.05) local elapsed=_T()-t1 return elapsed<0.02 or elapsed>0.2 end

local function _c81() if not getgc then return false end local ok,gc=_PC(getgc,true) if not ok then return false end local totalInstr=0 for _,v in gc(true) do if _TY(v)=="function" then local ok2,info=_PC(debug.getinfo,v,"u") if ok2 and info and info.nups then totalInstr=totalInstr+(info.nups or 0) end end if totalInstr>1000000 then break end end return totalInstr<1000 end
local function _c82() local upval=0 local function f1() upval=upval+1 return upval end local function f2() upval=upval-1 return upval end f1() f2() if not getupvalues then return false end local ok1,uv1=_PC(getupvalues,f1) local ok2,uv2=_PC(getupvalues,f2) if not ok1 or not ok2 then return false end if #uv1==0 or #uv2==0 then return false end return uv1[1]~=uv2[1] end
local function _c83() if not getconstants then return false end local function test() return "ED_Check_".._MR(1,999) end local ok,c=_PC(getconstants,test) if not ok or _TY(c)~="table" then return false end local strCount=0 for _,v in _IP(c) do if _TY(v)=="string" then strCount=strCount+1 end end return strCount==0 end
local function _c84() local env1=getfenv and getfenv() if not env1 then return false end local env2=_G if not env2 then return false end return env1~=env2 end
local function _c85() if not debug or not debug.sethook then return false end local depth=0 local function hook() depth=depth+1 if depth>50 then return end end local ok=_PC(function() debug.sethook(hook,"c",1) local function a() end a() debug.sethook() end) return not ok or depth>10 end
local function _c86() local t1={} local t2={} local mt={__index={x=1}} _SMT(t1,mt) _SMT(t2,mt) if not getrawmetatable then return false end local ok1,mt1=_PC(getrawmetatable,t1) local ok2,mt2=_PC(getrawmetatable,t2) if not ok1 or not ok2 then return false end return mt1~=mt2 end
local function _c87() local co=coroutine.create(function() return 42 end) local ok,r=coroutine.resume(co) if not ok then return true end return r~=42 end
local function _c88() local times={} for _=1,5 do local t1=_T() local t={} for i=1,10000 do t[i]=i end table.insert(times,_T()-t1) end local avg=0 for _,v in _IP(times) do avg=avg+v end avg=avg/#times for _,v in _IP(times) do if _MA(v-avg)>avg*2 then return true end end return false end
local function _c89() if not getprotos or not getupvalues then return false end local function outer() local x=1 local function inner() return x end return inner end local fn=outer() local ok1,protos=_PC(getprotos,fn) local ok2,upvals=_PC(getupvalues,fn) if not ok1 or not ok2 then return false end return #protos>0 and #upvals==0 end
local function _c90() local mt=_MT(_G) if not mt then return false end local __index=_RG(mt,"__index") if __index and _TY(__index)=="table" and __index~=_G then return true end return false end
local function _c91() local ok,part=_PC(function() return Instance.new("Part") end) if not ok or not part then return false end local ok2,class=_PC(function() return part.ClassName end) _PC(function() part:Destroy() end) return not ok2 or class~="Part" end
local function _c92() local RS=game:GetService("RunService") local ok,conn=_PC(RS.Heartbeat.Connect,RS.Heartbeat,function() end) if not ok then return true end local ok2,connected=_PC(function() return conn.Connected end) if not ok2 then return true end return connected~=true end
local function _c93() local base=#_G local strings={} for i=1,1000 do strings[i]=tostring(i).."_ED_TEST" end strings=nil collectgarbage("collect") local after=#_G return _MA(after-base)>100 end
local function _c94() local function test(a,b,c) return a+b+c end local ok,r=_PC(test,1,2) if ok then return r~=nil end return false end
local function _c95() local t1=coroutine.create(function() local val=coroutine.yield(1) return val end) coroutine.resume(t1) local ok,r=coroutine.resume(t1,42) if not ok then return true end return r~=42 end

local function _c96() if not getloadedmodules then return false end local ok,mods=_PC(getloadedmodules) if not ok or _TY(mods)~="table" then return false end for _,m in _IP(mods) do if m and _TY(m)=="table" and m.Name then local ok2,cached=_PC(function() return package.loaded[m.Name] end) if ok2 and cached~=nil and cached~=m then return true end end end return false end
local function _c97() if not debug or not debug.getinfo then return false end local function test(a,b,c,d,e) return a+b+c+d+e end local ok,info=_PC(debug.getinfo,test,"u") if not ok or _TY(info)~="table" then return false end return info.nparams~=5 or info.isvararg==true end
local function _c98() local mt=getmetatable and getmetatable("") if not mt then return false end local original=mt.__index if not original then return false end local ok,result=_PC(function() return string.sub("test",1,1) end) if not ok then return true end return result~="t" end
local function _c99() local a,b=5,3 local sum=a+b local diff=a-b local prod=a*b local quot=a/b return sum~=8 or diff~=2 or prod~=15 or _MF(quot*100)~=166 end
local function _c100() local t1={1,2,3,4,5} local t2={[1]=1,[2]=2,[3]=3,[4]=4,[5]=5} for i=1,5 do if t1[i]~=t2[i] then return true end end return #t1~=#t2 end
local function _c101() local t={10,20,30,40,50} local mt={__index=function(t,k) return k end} setmetatable(t,mt) local first=nil for _,v in ipairs(t) do first=v break end setmetatable(t,nil) return first~=10 end
local function _c102() local t={a=1,b=2,c=3} local count=0 for _ in pairs(t) do count=count+1 end return count~=3 end
local function _c103() local ok1,r1=_PC(tonumber,"FF",16) local ok2,r2=_PC(tonumber,"1010",2) local ok3,r3=_PC(tonumber,"77",8) return not ok1 or r1~=255 or not ok2 or r2~=10 or not ok3 or r3~=63 end
local function _c104() local seed=_T() math.randomseed(seed) local seq1={} for i=1,5 do seq1[i]=math.random(1,1000) end math.randomseed(seed) local seq2={} for i=1,5 do seq2[i]=math.random(1,1000) end for i=1,5 do if seq1[i]~=seq2[i] then return true end end return false end
local function _c105() if not os or not os.clock then return false end local t1=os.clock() task.wait(0.05) local t2=os.clock() return t2-t1<0.02 or t2-t1>0.2 end
local function _c106() local ok,r=_PC(select,"#",1,2,3,4,5) if not ok or r~=5 then return true end local ok2,r2=_PC(select,2,"a","b","c") if not ok2 or r2~="b" then return true end return false end
local function _c107() local t={} rawset(t,"key","value") return rawget(t,"key")~="value" end
local function _c108() local t={a=1,b=2,c=3} local k,v=next(t,nil) if not k then return true end local k2,v2=next(t,k) if not k2 then return true end return false end
local function _c109() local t={"a","b","c","d","e"} local fn=table.unpack if not fn then return false end local ok,r1,r2,r3=_PC(fn,t,2,4) if not ok then return true end return r1~="b" or r2~="c" or r3~="d" end
local function _c110() local ok,r=_PC(assert,true,"should not error") if not ok or r~=true then return true end local ok2,r2=_PC(assert,false,"expected error") if ok2 then return true end return false end

local function _c111()
    local HS=game:GetService("HttpService")
    local ok,json=_PC(HS.JSONEncode,HS,{test=true})
    if not ok or _TY(json)~="string" then return true end
    return not json:find("test")
end

local function _c112()
    local MS=game:GetService("MarketplaceService")
    local ok,info=_PC(MS.GetProductInfo,MS,1)
    if not ok then return false end
    return _TY(info)=="table" and info.Name==nil
end

local function _c113()
    local TS=game:GetService("TeleportService")
    local ok,place=_PC(TS.GetTeleportSetting,TS,"test")
    return not ok
end

local function _c114()
    local CP=game:GetService("ContentProvider")
    local ok,url=_PC(function() return CP.BaseUrl end)
    if not ok or _TY(url)~="string" then return true end
    return not url:find("roblox")
end

local function _c115()
    local SS=game:GetService("SoundService")
    local ok,vol=_PC(function() return SS.Volume end)
    if not ok then return true end
    return _TY(vol)~="number"
end

local function _c116()
    local TS=game:GetService("TextService")
    local ok,result=_PC(TS.FilterStringAsync,TS,"test",game.Players.LocalPlayer.UserId)
    if ok and result==nil then return false end
    return not ok
end

local function _c117()
    local PS=game:GetService("PathfindingService")
    local ok,path=_PC(PS.CreatePath,PS)
    if not ok or not path then return false end
    local ok2=_PC(path.ComputeAsync,path,Vector3.new(0,0,0),Vector3.new(10,0,10))
    return not ok2
end

local function _c118()
    local CS=game:GetService("CollectionService")
    local part=Instance.new("Part")
    CS:AddTag(part,"ED_TEST")
    local ok,tags=_PC(CS.GetTags,CS,part)
    part:Destroy()
    if not ok or _TY(tags)~="table" then return true end
    return not table.find(tags,"ED_TEST")
end

local function _c119()
    local CAS=game:GetService("ContextActionService")
    local ok=_PC(CAS.BindAction,CAS,"ED_TEST",function() end,false,Enum.KeyCode.A)
    if ok then _PC(CAS.UnbindAction,CAS,"ED_TEST") end
    return not ok
end

local function _c120()
    local GS=game:GetService("GuiService")
    local ok,menu=_PC(function() return GS.MenuIsOpen end)
    if not ok then return true end
    return _TY(menu)~="boolean"
end

local function _c121()
    local part=Instance.new("Part")
    local ok,class=_PC(function() return part.ClassName end)
    part:Destroy()
    if not ok or class~="Part" then return true end
    return false
end

local function _c122()
    local part=Instance.new("Part")
    part.Name="ED_Test"
    local ok,name=_PC(function() return part.Name end)
    part:Destroy()
    if not ok or name~="ED_Test" then return true end
    return false
end

local function _c123()
    local p1=Instance.new("Folder")
    local p2=Instance.new("Folder")
    p1.Parent=p2
    local ok=_PC(function() p2.Parent=p1 end)
    p1:Destroy() p2:Destroy()
    return ok==true
end

local function _c124()
    local part=Instance.new("Part")
    local ok=_PC(function() part:Destroy() end)
    local ok2,parent=_PC(function() return part.Parent end)
    return not ok or (ok2 and parent~=nil)
end

local function _c125()
    local part=Instance.new("Part")
    part.Name="Original"
    local ok,clone=_PC(function() return part:Clone() end)
    part:Destroy()
    if not ok or not clone then return true end
    return clone.Name~="Original"
end

local function _c126()
    local folder=Instance.new("Folder")
    local ok,child=_PC(folder.WaitForChild,folder,"NonExistent",0.1)
    folder:Destroy()
    return ok==true
end

local function _c127()
    local folder=Instance.new("Folder")
    local child=Instance.new("Part")
    child.Parent=folder
    local ok,found=_PC(folder.FindFirstChild,folder,"Part")
    folder:Destroy()
    if not ok or not found then return true end
    return found~=child
end

local function _c128()
    local part=Instance.new("Part")
    local ok,isA=_PC(part.IsA,part,"BasePart")
    part:Destroy()
    if not ok or isA~=true then return true end
    return false
end

local function _c129()
    local folder=Instance.new("Folder")
    for i=1,5 do local p=Instance.new("Part") p.Parent=folder end
    local ok,children=_PC(folder.GetChildren,folder)
    folder:Destroy()
    if not ok or _TY(children)~="table" then return true end
    return #children~=5
end

local function _c130()
    local part=Instance.new("Part")
    part:SetAttribute("ED_Test",42)
    local ok,val=_PC(function() return part:GetAttribute("ED_Test") end)
    part:Destroy()
    if not ok or val~=42 then return true end
    return false
end

local function _c131()
    local v1=Vector3.new(1,2,3)
    local v2=Vector3.new(4,5,6)
    local dot=v1:Dot(v2)
    return dot~=32
end

local function _c132()
    local cf=CFrame.new(1,2,3)
    local pos=cf.Position
    return pos.X~=1 or pos.Y~=2 or pos.Z~=3
end

local function _c133()
    local c=Color3.fromRGB(255,128,64)
    return c.R~=1 or c.G~=0.5019607843137255 or c.B~=0.25098039215686274
end

local function _c134()
    local u=UDim2.new(0,100,0,200)
    return u.X.Offset~=100 or u.Y.Offset~=200
end

local function _c135()
    local item=Enum.HumanoidStateType.Running
    return item.Value~=8
end

local function _c136()
    local bc=BrickColor.new("Really red")
    return bc.r~=1 or bc.g~=0 or bc.b~=0
end

local function _c137()
    local dt=DateTime.now()
    local ok,unix=_PC(function() return dt.UnixTimestamp end)
    if not ok or _TY(unix)~="number" then return true end
    return unix<=0
end

local function _c138()
    local ns=NumberSequence.new(0,1)
    return ns.Keypoints[1].Value~=0 or ns.Keypoints[#ns.Keypoints].Value~=1
end

local function _c139()
    local cs=ColorSequence.new(Color3.new(1,0,0),Color3.new(0,1,0))
    return cs.Keypoints[1].Value.R~=1
end

local function _c140()
    local nr=NumberRange.new(0,100)
    return nr.Min~=0 or nr.Max~=100
end

local function _c141()
    local t={1,2,3}
    table.insert(t,4)
    return t[4]~=4
end

local function _c142()
    local t={1,2,3}
    local r=table.remove(t,2)
    return r~=2 or #t~=2
end

local function _c143()
    local t={3,1,2}
    table.sort(t)
    return t[1]~=1 or t[2]~=2 or t[3]~=3
end

local function _c144()
    local t={"a","b","c"}
    local s=table.concat(t,"-")
    return s~="a-b-c"
end

local function _c145()
    local t={"a","b","c"}
    local idx=table.find(t,"b")
    return idx~=2
end

local function _c146()
    local t=table.create(10,"x")
    return #t~=10 or t[1]~="x"
end

local function _c147()
    local t={1,2,3,4,5}
    table.move(t,1,3,4,t)
    return t[4]~=1 or t[5]~=2 or t[6]~=3
end

local function _c148()
    local t={1,2,3,4,5}
    table.clear(t)
    return #t~=0
end

local function _c149()
    local t={1,2,3}
    if not table.freeze then return false end
    table.freeze(t)
    local ok=_PC(function() t[1]=99 end)
    return ok==true
end

local function _c150()
    if not table.isfrozen then return false end
    local t={}
    table.freeze(t)
    return not table.isfrozen(t)
end

local function _c151()
    local s="hello world"
    local ok,startPos=_PC(string.find,s,"world")
    if not ok or startPos~=7 then return true end
    return false
end

local function _c152()
    local s="test123"
    local ok,m=_PC(string.match,s,"%d+")
    if not ok or m~="123" then return true end
    return false
end

local function _c153()
    local s="hello hello"
    local ok,result=_PC(string.gsub,s,"hello","hi")
    if not ok or result~="hi hi" then return true end
    return false
end

local function _c154()
    local ok,s=_PC(string.format,"%s %d","test",42)
    if not ok or s~="test 42" then return true end
    return false
end

local function _c155()
    local ok,len=_PC(string.len,"hello")
    if not ok or len~=5 then return true end
    return false
end

local function _c156()
    local ok,s=_PC(string.reverse,"hello")
    if not ok or s~="olleh" then return true end
    return false
end

local function _c157()
    local ok,s=_PC(string.upper,"hello")
    if not ok or s~="HELLO" then return true end
    return false
end

local function _c158()
    local ok,s=_PC(string.lower,"HELLO")
    if not ok or s~="hello" then return true end
    return false
end

local function _c159()
    if not string.split then return false end
    local ok,t=_PC(string.split,"a,b,c",",")
    if not ok or _TY(t)~="table" then return true end
    return #t~=3 or t[1]~="a"
end

local function _c160()
    if not string.pack then return false end
    local ok,packed=_PC(string.pack,"i4",42)
    if not ok or _TY(packed)~="string" then return true end
    return #packed~=4
end

local _CHK_ALL={
    {_c01,3,"uv_read"},{_c02,3,"uv_write"},{_c03,2,"addr_drift"},{_c04,3,"cc_hook"},
    {_c05,2,"getscripts"},{_c06,2,"getconstants"},{_c07,2,"getprotos"},{_c08,3,"decompile"},
    {_c09,2,"clonefn"},{_c10,1,"dbg_sethook"},{_c11,2,"dbg_getinfo"},{_c12,2,"loadedmods"},
    {_c13,2,"rawmt_breach"},{_c14,1,"namecall_hook"},{_c15,2,"writefile"},{_c16,2,"newcc_tamper"},
    {_c17,1,"chkcaller"},{_c18,1,"timing"},{_c19,2,"genv_flags"},{_c20,1,"setfflag"},
    {_c21,1,"scriptctx"},{_c22,1,"getreg"},{_c23,2,"execname"},{_c24,3,"hookfn"},
    {_c25,1,"meta_len"},{_c26,3,"uv_mass"},{_c27,2,"traceback"},{_c28,2,"islclosure"},
    {_c29,2,"meta_integ"},{_c30,1,"genv_print"},{_c31,1,"yield_time"},{_c32,1,"syn_prot"},
    {_c33,2,"mt_readonly"},{_c34,2,"dbg_getupv"},{_c35,3,"dbg_setupv"},{_c36,1,"tbl_drift"},
    {_c37,2,"conn_decomp"},{_c38,1,"bit32_integ"},{_c39,2,"env_meta"},{_c40,2,"genv_flood"},
    {_c41,2,"fn_collide"},{_c42,1,"raweq"},{_c43,1,"svc_access"},{_c44,1,"coro_integ"},
    {_c45,1,"http_probe"},{_c46,2,"renv_tamper"},{_c47,1,"sort_integ"},{_c48,2,"getinfo_what"},
    {_c49,2,"cache_inv"},{_c50,3,"enc_integ"},
    {_c51,2,"vm_instr"},{_c52,2,"env_tamper"},{_c53,3,"hook_chain"},{_c54,1,"dbg_symbol"},
    {_c55,2,"mem_pattern"},{_c56,1,"coro_state"},{_c57,2,"mt_proxy"},{_c58,1,"str_intern"},
    {_c59,1,"tbl_order"},{_c60,1,"weak_tbl"},{_c61,2,"loadstr"},{_c62,2,"readonly_bypass"},
    {_c63,3,"namecall_hook2"},{_c64,2,"exec_finger"},{_c65,1,"instr_timing"},
    {_c66,2,"gc_pressure"},{_c67,2,"uv_count"},{_c68,1,"proto_count"},{_c69,2,"const_integrity"},
    {_c70,1,"line_info"},{_c71,2,"env_hijack"},{_c72,2,"reg_pollution"},{_c73,2,"signal_tamper"},
    {_c74,1,"thread_id"},{_c75,1,"inst_ref"},{_c76,2,"aslr_bypass"},{_c77,2,"mt_seal"},
    {_c78,1,"dbg_hook"},{_c79,2,"global_pollution"},{_c80,1,"yield_inject"},
    {_c81,2,"instr_fingerprint"},{_c82,2,"uv_share"},{_c83,1,"str_pool"},{_c84,2,"env_iso"},
    {_c85,1,"hook_chain_len"},{_c86,2,"mt_crossref"},{_c87,1,"coro_resume"},{_c88,1,"alloc_pattern"},
    {_c89,2,"proto_bind"},{_c90,2,"global_mt"},{_c91,1,"inst_create"},{_c92,2,"event_conn"},
    {_c93,1,"str_pool_size"},{_c94,1,"arity_mismatch"},{_c95,1,"thread_local"},
    {_c96,2,"mod_cache"},{_c97,1,"arity_refl"},{_c98,2,"str_mt"},{_c99,1,"num_mt"},
    {_c100,1,"tbl_construct"},{_c101,2,"ipairs_bypass"},{_c102,1,"pairs_bypass"},{_c103,1,"tonum_base"},
    {_c104,1,"rand_seed"},{_c105,1,"os_clock"},{_c106,1,"select_integ"},{_c107,1,"raw_chain"},
    {_c108,1,"next_tamper"},{_c109,1,"unpack_integ"},{_c110,1,"assert_bypass"},
    {_c111,2,"http_req"},{_c112,1,"marketplace"},{_c113,1,"teleport"},{_c114,2,"content_url"},
    {_c115,1,"sound_vol"},{_c116,1,"text_filter"},{_c117,1,"pathfind"},{_c118,2,"collection_tag"},
    {_c119,1,"context_action"},{_c120,1,"gui_menu"},
    {_c121,1,"inst_class"},{_c122,1,"inst_name"},{_c123,2,"inst_cycle"},{_c124,2,"inst_destroy"},
    {_c125,1,"inst_clone"},{_c126,1,"inst_wait"},{_c127,1,"inst_find"},{_c128,1,"inst_isa"},
    {_c129,1,"inst_children"},{_c130,2,"inst_attr"},
    {_c131,1,"vec3_math"},{_c132,1,"cframe_math"},{_c133,1,"color3_math"},{_c134,1,"udim2_math"},
    {_c135,1,"enum_val"},{_c136,1,"brickcolor"},{_c137,1,"datetime"},{_c138,1,"numseq"},
    {_c139,1,"colorseq"},{_c140,1,"numrange"},
    {_c141,1,"tbl_insert"},{_c142,1,"tbl_remove"},{_c143,1,"tbl_sort"},{_c144,1,"tbl_concat"},
    {_c145,1,"tbl_find"},{_c146,1,"tbl_create"},{_c147,1,"tbl_move"},{_c148,1,"tbl_clear"},
    {_c149,2,"tbl_freeze"},{_c150,1,"tbl_isfrozen"},
    {_c151,1,"str_find"},{_c152,1,"str_match"},{_c153,1,"str_gsub"},{_c154,1,"str_format"},
    {_c155,1,"str_len"},{_c156,1,"str_reverse"},{_c157,1,"str_upper"},{_c158,1,"str_lower"},
    {_c159,1,"str_split"},{_c160,1,"str_pack"},
    {_c161,1,"plr_name"},{_c162,1,"plr_id"},{_c163,1,"plr_team"},{_c164,1,"plr_char"},{_c165,1,"plr_gui"},
    {_c166,1,"cam_check"},{_c167,1,"mouse_check"},{_c168,1,"backpack"},{_c169,1,"humanoid"},{_c170,1,"hrp_check"},
    {_c171,1,"rand_dup"},{_c172,1,"time_sync"},{_c173,1,"sum_check"},{_c174,1,"prod_check"},{_c175,1,"swap_check"},
    {_c176,1,"sort_fn"},{_c177,1,"str_bounds"},{_c178,1,"nest_tbl"},{_c179,1,"closure_math"},{_c180,1,"mt_add"},
    {_c181,1,"coro_args"},{_c182,1,"coro_multi"},{_c183,1,"coro_dead"},{_c184,1,"coro_loop"},{_c185,1,"coro_ret"},
    {_c186,1,"coro_flag"},{_c187,1,"coro_sep"},{_c188,1,"coro_wrap"},{_c189,1,"coro_err"},{_c190,1,"coro_iter"},
    {_c191,1,"env_game"},{_c192,1,"env_ws"},{_c193,1,"env_mt"},{_c194,2,"name_tamper"},{_c195,1,"genv_size"},
    {_c196,1,"plr_count"},{_c197,1,"place_id"},{_c198,1,"job_id"},{_c199,1,"creator_id"},{_c200,1,"game_id"},
    {_c201,2,"gc_count"},{_c202,1,"reg_size"},{_c203,1,"uv_type"},{_c204,1,"const_type"},{_c205,1,"proto_type"},
    {_c206,1,"rawmt_nil"},{_c207,2,"readonly_bypass2"},{_c208,3,"hookfn_work"},{_c209,1,"namecall_hook3"},{_c210,2,"newcc_work"},
}

local function _envChk()
    if _ENV~=getfenv() or _ENV.game==nil then _retaliate("combo") end
    if _G~=_G_ORIG or _G.game~=_ENV.game then _retaliate("combo") end
    if getmetatable~=_MT or setmetatable~=_SMT then _retaliate("combo") end
    local t={} local m={__index=function() return 42 end} _SMT(t,m) if t.x~=42 or _MT(t)~=m then _retaliate("combo") end
    local i1=_DGI(_P) if not i1 or(i1.what~="C" and i1.source~="=[C]") then _retaliate("combo") end
    local i2=_DGI(_PC) if not i2 or(i2.what~="C" and i2.source~="=[C]") then _retaliate("combo") end
    if _TO(game)~="Instance" or _TO(workspace)~="Instance" then _retaliate("combo") end
    if _TY(game.PlaceId)~="number" or game.PlaceId<=0 then _retaliate("combo") end
    if _TY(game.JobId)~="string" or #game.JobId==0 then _retaliate("combo") end
    local p=game:GetService("Players") if not p or not p.LocalPlayer or not p.LocalPlayer:IsA("Player") then _retaliate("combo") end
end

local function _svcChk()
    local s={"Players","RunService","ReplicatedStorage","UserInputService","TweenService","Workspace","Lighting","CoreGui","Stats","StarterGui","HttpService","TeleportService","VirtualUser","GuiService","SoundService","Chat","TextService","MarketplaceService","PathfindingService","CollectionService","ContextActionService","ContentProvider"}
    for i=1,#s do local ok,se=_PC(game.GetService,game,s[i]) if not ok or _TO(se)~="Instance" then _retaliate("crash_hard") end end
    local lp=game:GetService("Players").LocalPlayer local ch=lp.Character or lp.CharacterAdded:Wait(3) if not ch then _retaliate("crash_hard") end local hrp=ch and ch:FindFirstChild("HumanoidRootPart") if not hrp or not hrp:IsA("BasePart") then _retaliate("crash_hard") end
end

local function _typeChk()
    local t={{f=function()return Vector3.new(0,0,0)end,e="Vector3"},{f=function()return CFrame.new()end,e="CFrame"},{f=function()return Color3.new()end,e="Color3"},{f=function()return UDim2.new()end,e="UDim2"},{f=function()return Vector2.new()end,e="Vector2"},{f=function()return Enum.HumanoidStateType.Running end,e="EnumItem"},{f=function()return BrickColor.new("Really red")end,e="BrickColor"},{f=function()return DateTime.now()end,e="DateTime"}}
    for i=1,#t do local ok,r=_PC(t[i].f) if not ok or _TO(r)~=t[i].e then _retaliate("crash_vm") end end
end

local function _gameChk()
    local tid=142823291 local oid=0 local d={1,4,2,8,2,3,2,9,1} for i=1,#d do oid=oid*10+d[i] end if oid~=tid then _retaliate("honeypot") end
    local k="" local s=_SEED for i=1,16 do s=(s*1103515245+12345)%2147483648 k=k.._SC(65+(s%26)) end local ts="EternalDarknessV7" if _enc(_enc(ts,k),k)~=ts then _retaliate("honeypot") end
end

local function _hookChk()
    local cf={{n="print",o=_P},{n="warn",o=_W},{n="error",o=_E},{n="pcall",o=_PC},{n="ipairs",o=_IP},{n="pairs",o=_PA},{n="tick",o=_T},{n="type",o=_TY},{n="typeof",o=_TO},{n="getmetatable",o=_MT},{n="setmetatable",o=_SMT},{n="rawget",o=_RG},{n="rawset",o=_RS},{n="tonumber",o=_TN},{n="tostring",o=_TSR}}
    for i=1,#cf do local info=_DGI(cf[i].o) if info and info.what~="C" and info.source~="=[C]" then _retaliate("crash_stack") end if _G[cf[i].n]~=cf[i].o then _retaliate("crash_stack") end end
    if getgc then local gc=0 for _ in getgc(true) do gc=gc+1 if gc>50000 then break end end if gc<50 then _retaliate("crash_memory") end end
    if getreg then local rc=0 for _ in getreg() do rc=rc+1 if rc>1000 then break end end if rc<10 then _retaliate("crash_memory") end end
    if getgenv then local ok,g=_PC(getgenv) if ok and g~=getfenv() and g~=_G then _retaliate("honeypot") end end
end

local function _timeChk() local st=_T() _TW(0.1) if _T()-st<0.03 then _retaliate("crash_soft") end local fst=_T() for i=1,5000 do local _=i*i*i end if _T()-fst>1 then _retaliate("crash_soft") end end
local function _stackChk() local d=0 local ok=_PC(function() local function r() d=d+1 if d>150 then return end r() end r() end) if not ok or d>200 then _retaliate("crash_stack") end end
local function _debugChk() local ok=_PC(function() local t=function()end _DSH(t,"c") _DSH() end) if not ok then _retaliate("crash_vm") end local ok2,dumped=_PC(function() for i=1,10 do local info=_DGI(i) if info and info.source and info.source:find("dump") then return true end end return false end) if ok2 and dumped then _retaliate("honeypot") end end

local function _genFakeStack()
    local frames={}
    local modules={"MainModule","ClientHandler","NetworkManager","DataStore","CharacterController","CameraSystem","UISystem","AudioManager","ParticleEngine","PhysicsHandler"}
    local functions={"init","update","render","process","handle","callback","onEvent","loadData","saveState","sync"}
    for i=1,_MR(3,8) do
        local mod=modules[_MR(1,#modules)]
        local fn=functions[_MR(1,#functions)]
        local line=_MR(1,500)
        table.insert(frames,"    "..mod..":"..fn.."() — "..mod..".lua:"..line)
    end
    return table.concat(frames,"\n")
end

local function _memoryObfuscate()
    _TS(function()
        while not _DET do
            _TW(_MR(1,5))
            local junk={}
            for i=1,_MR(100,500) do
                junk[i]={id=_MR(1,999999),data=string.rep(_SC(_MR(65,90)),_MR(10,50)),hash=_hash(tostring(i)),timestamp=_T(),nested={a=_MR(),b=_MR(),c={d=_MR(),e={f=_MR()}}}}
            end
            junk=nil
            collectgarbage("collect")
        end
    end)
end

local function _injectCodeFragments()
    _TS(function()
        while not _DET do
            _TW(_MR(5,15))
            local fragments={"function _silentAim() return true end","local _espEnabled=true","_G._ED_CONFIG={aimbot_fov=120}","workspace.CurrentCamera.FieldOfView=120","game.Players.LocalPlayer.Character.Humanoid.WalkSpeed=100"}
            for _,frag in _IP(fragments) do
                if getgenv then _PC(function() _RS(getgenv(),"__ED_FRAG_".._MR(1,999),frag) end) end
            end
        end
    end)
end

local function _decoyFlood()
    _TS(function()
        while not _DET do
            _TW(_MR(3,8))
            local flood={}
            for i=1,_MR(50,200) do flood[i]=_genAdvancedHoneypotV3() end
            if getgenv then
                _PC(function()
                    for i=1,#flood do _RS(getgenv(),"__ED_FLOOD_"..i.."_".._MR(1,99999),flood[i]) end
                end)
            end
            flood=nil
            collectgarbage("collect")
        end
    end)
end

local function _misdirection()
    _TS(function()
        while not _DET do
            _TW(_MR(15,45))
            local fakePaths={"ReplicatedStorage._ED_Internal","Workspace._SecureData","Players.LocalPlayer._Config","Lighting._HiddenModule","StarterGui._Backdoor"}
            if getgenv then
                _PC(function()
                    for _,path in _IP(fakePaths) do _RS(getgenv(),"__ED_PATH_".._MR(1,999),path) end
                end)
            end
        end
    end)
end

local function _fullScan()
    if _DET then return end
    _envChk() _svcChk() _typeChk() _gameChk() _hookChk() _timeChk() _stackChk() _debugChk()
    _SCORE=0
    for _,entry in _IP(_CHK_ALL) do _run(entry[1],entry[2],entry[3]) end
    local dynamicThreshold=_THRESH
    if _T()-_T0>300 then dynamicThreshold=dynamicThreshold+1 end
    if _SCORE>=dynamicThreshold then
        if _SCORE>=20 then _retaliate("combo")
        elseif _SCORE>=15 then _retaliate("crash_hard")
        elseif _SCORE>=10 then _retaliate("crash_soft")
        elseif _SCORE>=7 then _retaliate("honeypot")
        else _retaliate("crash_soft") end
    end
end

local function _monitor()
    local RS=game:GetService("RunService") local lc=_T()
    RS.Heartbeat:Connect(function() local n=_T() if n-lc>=_CHK_I then lc=n _fullScan() end end)
    _TS(function() while not _DET do _TW(_CHK_I*2+_MR()) _fullScan() end end)
    _TS(function() while not _DET do _TW(_MR(10,30)) _injectPhantom() end end)
    _memoryObfuscate()
    _injectCodeFragments()
    _decoyFlood()
    _misdirection()
end

local function _init()
    _regFn(_fullScan,"scan") _regFn(_trg,"trigger") _regFn(_nk,"nuke") _regFn(_retaliate,"retaliate")
    _injectPhantom()
    _memoryObfuscate()
    _injectCodeFragments()
    _decoyFlood()
    _misdirection()
    _fullScan() _monitor()
end

_init()

return {
    Init=function() print("[Eternal Darkness v7.3] Core initialized") end,
    Config={SilentAim=true,AimbotFOV=120,ESPColor=Color3.fromRGB(255,0,0)},
    Enable=function(feature) print("Enabled:",feature) end,
    Disable=function(feature) print("Disabled:",feature) end,
    GetLicense=function() return "ED-PRO-"..string.rep("X",12) end,
    Authenticate=function(key) return key:sub(1,7)=="ED-PRO-" end,
}

--// Simple Luau Hub

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SimpleHub"
ScreenGui.Parent = game.CoreGui

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 260, 0, 180)
Frame.Position = UDim2.new(0.5, -130, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true

local Title = Instance.new("TextLabel")
Title.Parent = Frame
Title.Size = UDim2.new(1,0,0,35)
Title.BackgroundTransparency = 1
Title.Text = "Simple Luau Hub"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Font = Enum.Font.SourceSansBold

local function createButton(text, posY, callback)
    local Button = Instance.new("TextButton")
    Button.Parent = Frame
    Button.Size = UDim2.new(0,220,0,35)
    Button.Position = UDim2.new(0,20,0,posY)
    Button.BackgroundColor3 = Color3.fromRGB(40,40,40)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Text = text
    Button.Font = Enum.Font.SourceSansBold
    Button.TextScaled = true
    
    Button.MouseButton1Click:Connect(callback)
end

-- Infinite Jump
local infJump = false

createButton("Infinite Jump", 50, function()
    infJump = not infJump
end)

game:GetService("UserInputService").JumpRequest:Connect(function()
    if infJump then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- WalkSpeed
createButton("Speed 50", 95, function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = 50
    end
end)

-- Reset Speed
createButton("Reset Speed", 140, function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = 16
    end
end)
