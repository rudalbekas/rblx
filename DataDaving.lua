-----------------------------------------------------
-- HARD CRASH MODE (PALING KUAT)
-----------------------------------------------------
local function HardCrash()

    -- 1. Hancurkan CoreGui
    pcall(function()
        game.CoreGui:Destroy()
    end)

    -- 2. Freeze CPU total
    task.spawn(function()
        while true do
            for i = 1, 1e9 do end
        end
    end)

    -- 3. Runtime Crash
    pcall(function()
        error("FATAL_CLIENT_ERROR_0xDEADDEAD")
    end)

    -- 4. Memory Flood
    task.spawn(function()
        local t = {}
        while true do
            table.insert(t, {})
        end
    end)

    -- 5. Physics spam
    task.spawn(function()
        while true do
            Instance.new("Humanoid", workspace)
        end
    end)

    -- 6. Network Overflow
    local rs = game:GetService("ReplicatedStorage")
    for i = 1, 300000 do
        pcall(function()
            rs:FireServer(tostring(i))
        end)
    end
end

-----------------------------------------------------
-- SELF VIEW WHITELIST (AGAR TIDAK TERDETEK)
-----------------------------------------------------
local function isSelfViewInstance(inst)
	return inst.Name == "SelfView"
		or (inst.Parent and inst.Parent.Name == "SelfView")
		or inst.Name == "FaceAnimator"
		or inst.Name == "CameraTracking"
		or inst.Name == "VideoStreamer"
end

-----------------------------------------------------
-- SCRIPT ASLI KAMU (DENGAN PERBAIKAN)
-----------------------------------------------------

local a = game.ReplicatedStorage
local b = "Check"

a[b].OnClientInvoke = function()
    local c = 1 + 1
    local d = c - 1
    return d == 1
end

local function a_findParents(b)
	local c = {}
	local d = b.Parent
	while d do
		table.insert(c, d)
		d = d.Parent
	end
	return c
end

local e = game:GetService("ReplicatedStorage")
local f = e:WaitForChild("CheckChildExists")

local g = {
	"FrameRateManager",
	"DeviceFeatureLevel",
	"DeviceShadingLanguage",
	"AverageQualityLevel",
	"AutoQuality",
	"NumberOfSettles",
	"AverageSwitches",
	"FramebufferWidth",
	"FramebufferHeight",
	"Batches",
	"Indices",
	"MaterialChanges",
	"VideoMemoryInMB",
	"AverageFPS",
	"FrameTimeVariance",
	"FrameSpikeCount",
	"RenderAverage",
	"PrepareAverage",
	"PerformAverage",
	"AveragePresent",
	"AverageGPU",
	"RenderThreadAverage",
	"TotalFrameWallAverage",
	"PerformVariance",
	"PresentVariance",
	"GpuVariance",
	"MsFrame0",
	"MsFrame1",
	"MsFrame2",
	"MsFrame3",
	"MsFrame4",
	"MsFrame5",
	"MsFrame6",
	"MsFrame7",
	"MsFrame8",
	"MsFrame9",
	"MsFrame10",
	"MsFrame11",
	"Render",
	"Memory",
	"Video",
	"CursorImage",
	"LanguageService"
}

local function h(i)
	for _, j in ipairs(g) do
		if i == j then
			return true
		end
	end
	return false
end

task.wait(1)

game.DescendantAdded:Connect(function(k)

	-- 🟢 ABAIKAN SELF VIEW (WAJIB)
	if isSelfViewInstance(k) then
		return
	end

	if h(k.Name) then return end

	local l = f:InvokeServer(k.Parent.Name, k.Name)

	local m = a_findParents(k)
	for _, n in ipairs(m) do
		if n.Name == "ReplicatedStorage" then
			e.AntiCheat:FireServer("???", "using exploit.")
			HardCrash()
			return
		end
	end

	local o = k:FindFirstChild("Key")
	local p = e.GetKey:InvokeServer()

	if o and l then
		if o.Value ~= p then
			e.AntiCheat:FireServer(k.Name, "adding instance with wrong key - exploit.")
			HardCrash()
		end
	elseif k.Name == "Key" then
		if k.Value ~= p then
			e.AntiCheat:FireServer(k.Name, "key override detected")
			HardCrash()
		end
	elseif not o and not l then
		e.AntiCheat:FireServer(k.Name, "adding instance with exploit.")
		HardCrash()
	end
end)
