local v1 = game:GetService("Players")
local vu2 = game:GetService("TweenService")
local v3 = game:GetService("UserInputService")
local vu4 = v1.LocalPlayer
local vu5 = true
local vu6 = "rbxassetid://12296113986"  -- Animation ID của Lethal Dash
local v7 = vu4
local v8 = vu4.WaitForChild(v7, "PlayerGui")
local v9 = Instance.new("ScreenGui")
v9.Name = "ScriptToggleUI"
v9.ResetOnSpawn = false
v9.Parent = v8
local vu10 = Instance.new("TextButton")
vu10.Name = "ToggleButton"
vu10.Size = UDim2.new(0, 60, 0, 40)
vu10.Position = UDim2.new(0, 20, 0, 120)
vu10.AnchorPoint = Vector2.new(0, 0)
vu10.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
vu10.BackgroundTransparency = 1
vu10.BorderSizePixel = 0
vu10.Text = "ON"
vu10.Font = Enum.Font.GothamBold
vu10.TextColor3 = Color3.fromRGB(255, 255, 255)
vu10.TextScaled = true
vu10.TextTransparency = 1
vu10.AutoButtonColor = false
vu10.Parent = v9
vu10.Active = true
local vu11 = Instance.new("UIStroke")
vu11.Parent = vu10
vu11.Color = Color3.new(1, 1, 1)
vu11.Thickness = 1
vu11.Transparency = 1
local v12 = Instance.new("UICorner")
v12.Parent = vu10
v12.CornerRadius = UDim.new(0, 6)
local v13 = vu2
local v14 = vu2.Create(v13, vu10, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    BackgroundTransparency = 0,
    TextTransparency = 0
})
local v15 = vu2
local v16 = vu2.Create(v15, vu11, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Transparency = 0
})
v14:Play()
v16:Play();
(function(p17)
    if p17 then
        vu2:Create(vu10, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0,
            TextTransparency = 0
        }):Play()
        vu2:Create(vu11, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 0
        }):Play()
        vu10.Text = "ON"
    else
        vu2:Create(vu10, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.6,
            TextTransparency = 0.6
        }):Play()
        vu2:Create(vu11, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 0.6
        }):Play()
        vu10.Text = "OFF"
    end
end)(vu5)
vu10.MouseButton1Click:Connect(function()
    vu5 = not vu5
    local v18 = vu2:Create(vu10, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = math.clamp(vu10.BackgroundTransparency + 0.15, 0, 1),
        TextTransparency = math.clamp(vu10.TextTransparency + 0.15, 0, 1)
    })
    local v19 = {
        BackgroundTransparency = vu5 and 0 or 0.6,
        TextTransparency = vu5 and 0 or 0.6
    }
    local v20 = vu2:Create(vu10, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v19)
    local v21 = vu2:Create(vu11, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = math.clamp(vu11.Transparency + 0.15, 0, 1)
    })
    local v22 = {
        Transparency = vu5 and 0 or 0.6
    }
    local v23 = vu2:Create(vu11, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v22)
    v18:Play()
    v21:Play()
    v18.Completed:Wait()
    v20:Play()
    v23:Play()
    vu10.Text = vu5 and "ON" or "OFF"
end)
local vu24 = false
local vu25 = nil
local vu26 = nil
local vu27 = nil
local function vu30(p28)
    local v29 = p28.Position - vu26
    vu10.Position = UDim2.new(math.clamp(vu27.X.Scale, 0, 1), vu27.X.Offset + v29.X, math.clamp(vu27.Y.Scale, 0, 1), vu27.Y.Offset + v29.Y)
end
vu10.InputBegan:Connect(function(pu31)
    if pu31.UserInputType == Enum.UserInputType.MouseButton1 or pu31.UserInputType == Enum.UserInputType.Touch then
        vu24 = true
        vu26 = pu31.Position
        vu27 = vu10.Position
        pu31.Changed:Connect(function()
            if pu31.UserInputState == Enum.UserInputState.End then
                vu24 = false
            end
        end)
    end
end)
vu10.InputChanged:Connect(function(p32)
    if p32.UserInputType == Enum.UserInputType.MouseMovement or p32.UserInputType == Enum.UserInputType.Touch then
        vu25 = p32
    end
end)
v3.InputChanged:Connect(function(p33)
    if p33 == vu25 and vu24 then
        vu30(p33)
    end
end)
local vu34 = nil
local function vu37(pu35, pu36)
    spawn(function()
        while pu36[1] do
            pu35.Jump = true
            task.wait()
        end
        pu35.Jump = false
    end)
end

-- PHẦN CHÍNH ĐÃ ĐƯỢC CHỈNH SỬA - LETHAL DASH XOAY VÒNG TRÒN
local function vu49(p38)
    if vu5 then
        if p38 and p38.Animation then
            if p38.Animation.AnimationId == vu6 then  -- Khi phát hiện animation Lethal Dash
                task.spawn(function()
                    wait(1.7)  -- Đợi animation bắt đầu
                    local v39 = vu4.Character
                    if v39 then
                        local v40 = v39:FindFirstChild("HumanoidRootPart")
                        local v41 = v39:FindFirstChild("Humanoid")
                        if v40 and v41 then
                            local v42 = { true }
                            vu37(v41, v42)  -- Giữ jump
                            v41.AutoRotate = false
                            
                            -- Nhảy lên cao
                            local v43 = vu2:Create(v40, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                CFrame = v40.CFrame + Vector3.new(0, 10, 0)
                            })
                            v43:Play()
                            v43.Completed:Wait()
                            
                            -- Gửi signal dash
                            local vu44 = v39:FindFirstChild("Communicate")
                            if vu44 and typeof(vu44.FireServer) == "function" then
                                local vu45 = {
                                    {
                                        Dash = Enum.KeyCode.W,
                                        Key = Enum.KeyCode.Q,
                                        Goal = "KeyPress"
                                    }
                                }
                                pcall(function()
                                    vu44:FireServer(unpack(vu45))
                                end)
                            end
                            
                            task.wait(0.1)
                            
                            -- XOAY VÒNG TRÒN 360 ĐỘ - LETHAL DASH CHÍNH
                            local startTime = tick()
                            local rotationDuration = 1.2  -- Thời gian xoay (giây)
                            local totalRotation = 0
                            local runConnection = nil
                            
                            runConnection = game:GetService("RunService").Heartbeat:Connect(function()
                                local elapsed = tick() - startTime
                                if elapsed < rotationDuration then
                                    -- Xoay 360 độ * 2 = 720 độ (2 vòng)
                                    local targetRotation = (elapsed / rotationDuration) * 720
                                    local rotationStep = targetRotation - totalRotation
                                    totalRotation = targetRotation
                                    
                                    -- Xoay nhân vật
                                    v40.CFrame = v40.CFrame * CFrame.Angles(0, math.rad(rotationStep), 0)
                                    
                                    -- Xoay camera theo
                                    local v46 = workspace.CurrentCamera or workspace:FindFirstChildOfClass("Camera")
                                    if v46 then
                                        local distance = (v46.CFrame.Position - v40.Position).Magnitude
                                        v46.CFrame = CFrame.new(v40.Position - v40.CFrame.LookVector * distance + Vector3.new(0, 2), v40.Position)
                                    end
                                else
                                    -- Kết thúc xoay
                                    if runConnection then
                                        runConnection:Disconnect()
                                    end
                                end
                            end)
                            
                            -- Giữ xoay trong suốt thời gian
                            task.wait(rotationDuration)
                            
                            -- Xoay thêm một lần nữa cho đẹp (tùy chọn)
                            v40.CFrame = v40.CFrame * CFrame.Angles(0, math.rad(360), 0)
                            
                            -- Cập nhật camera lần cuối
                            local v46 = workspace.CurrentCamera or workspace:FindFirstChildOfClass("Camera")
                            if v46 then
                                local v48 = (v46.CFrame.Position - v40.Position).Magnitude
                                v46.CFrame = CFrame.new(v40.Position - v40.CFrame.LookVector * v48 + Vector3.new(0, 2), v40.Position)
                            end
                            
                            v42[1] = false  -- Dừng jump
                        end
                    else
                        return
                    end
                end)
            end
        else
            return
        end
    else
        return
    end
end

local function v50()
    if vu34 then
        vu34:Disconnect()
    end
    vu34 = (vu4.Character or vu4.CharacterAdded:Wait()):WaitForChild("Humanoid").AnimationPlayed:Connect(vu49)
end
v50()
vu4.CharacterAdded:Connect(v50)

-- Phần còn lại giữ nguyên (intro animation, clipboard, v.v.)
local v51 = game:GetService("Players")
local vu52 = game:GetService("TweenService")
local vu53 = game:GetService("RunService")
local v54 = v51.LocalPlayer
if not v54 then
    v51:GetPropertyChangedSignal("LocalPlayer"):Wait()
    v54 = v51.LocalPlayer
end
local vu55 = v54:WaitForChild("PlayerGui")
local vu56 = 1.6
local vu57 = 0.8
local vu58 = 4 - vu56 - vu57
local v59 = Enum.Font.GothamBlack
local v60 = Color3.fromRGB(255, 255, 255)
local v61 = Color3.fromRGB(0, 0, 0)
local v62 = {
    Vector2.new(- 1, 0),
    Vector2.new(1, 0),
    Vector2.new(0, - 1),
    Vector2.new(0, 1),
    Vector2.new(- 0.7, - 0.7),
    Vector2.new(0.7, 0.7),
    Vector2.new(- 0.7, 0.7),
    Vector2.new(0.7, - 0.7)
}
local v63 = UDim2.new(0.7, 0, 0.12, 0)
local v64 = Vector2.new(0.5, 0.5)
local vu65 = UDim2.new(0.5, 0, 0.5, 0)
local vu66 = Enum.EasingStyle.Sine
local vu67 = Enum.EasingStyle.Back
local v68, v69, v70 = ipairs(vu55:GetChildren())
local function vu78(p71, p72)
    local v73 = Instance.new(p71)
    if p72 then
        local v74, v75, v76 = pairs(p72)
        while true do
            local v77
            v76, v77 = v74(v75, v76)
            if v76 == nil then
                break
            end
            v73[v76] = v77
        end
    end
    return v73
end
local v79 = 1
local v80 = "Made by ThanhDuy"
local v81 = 0.7
local v82 = 40
local v83 = true
local function v94(p84)
    local v85, v86
    if type(setclipboard) ~= "function" then
        v85 = false
        v86 = nil
    else
        local v87
        v87, v86 = pcall(setclipboard, p84)
        if v87 then
            return true
        end
        v85 = true
    end
    if syn and syn.set_clipboard then
        local v88
        v88, v86 = pcall(syn.set_clipboard, p84)
        if v88 then
            return true
        end
        v85 = true
    end
    local v89, v90, v91 = ipairs({
        "setclipboard",
        "toClipboard",
        "setClipboard",
        "clip",
        "clipboard",
        "set_clipboard",
        "setClipBoard",
        "write_clipboard"
    })
    while true do
        local v92
        v91, v92 = v89(v90, v91)
        if v91 == nil then
            break
        end
        if _G[v92] and type(_G[v92]) == "function" then
            local v93
            v93, v86 = pcall(_G[v92], p84)
            if v93 then
                return true
            end
            v85 = true
        end
    end
    return false, v85 and v86 and v86 or "no clipboard API available"
end
local v95 = 138857089980331
local v96 = "https://discord.gg/bjR5rYSP9R"
while true do
    local v97, v98 = v68(v69, v70)
    if v97 == nil then
        break
    end
    v70 = v97
    if v98.Name == "concacIntroGui" then
        v98:Destroy()
    end
end
local vu99 = vu78("ScreenGui", {
    Name = "concacIntroGui",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 9999
})
vu99.Parent = vu55
local vu100 = vu78("Frame", {
    Name = "MainFrame",
    AnchorPoint = v64,
    Size = v63,
    Position = vu65,
    BackgroundTransparency = v79,
    BorderSizePixel = 0,
    ZIndex = 10
})
vu100.Parent = vu99
local v101 = vu78("Frame", {
    Name = "TextContainer",
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 11
})
v101.Parent = vu100
local v102, v103, v104 = ipairs(v62)
local vu105 = {}
while true do
    local v106
    v104, v106 = v102(v103, v104)
    if v104 == nil then
        break
    end
    local v107 = vu78("TextLabel", {
        Name = "Outline" .. v104,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0 + v106.X, 0.5, 0 + v106.Y),
        Size = UDim2.new(0.95, 0, 0.95, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = v80,
        TextColor3 = v61,
        TextTransparency = 1 - v81,
        TextSize = v82,
        TextScaled = v83,
        Font = v59,
        ZIndex = 12,
        TextWrapped = true,
        TextStrokeTransparency = 1,
        Rotation = 0
    })
    v107.Parent = v101
    table.insert(vu105, v107)
end
local vu108 = vu78("TextLabel", {
    Name = "MainLabel",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0.95, 0, 0.95, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Text = v80,
    TextColor3 = v60,
    TextTransparency = 0,
    TextSize = v82,
    TextScaled = v83,
    Font = v59,
    ZIndex = 13,
    TextWrapped = true,
    TextStrokeTransparency = 1
})
vu108.Parent = v101
local v109 = vu78("ImageLabel", {
    Name = "FlourishLeft",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(0.5, - vu100.AbsoluteSize.X * 0.5, 0.5, 0),
    Size = UDim2.new(0.1, 0, 0.6, 0),
    BackgroundTransparency = 1,
    Image = "rbxassetid://0",
    ZIndex = 9,
    Visible = false
})
v109.Parent = vu100
local v110 = v109:Clone()
v110.Name = "FlourishRight"
v110.AnchorPoint = Vector2.new(0, 0.5)
v110.Position = UDim2.new(0.5, vu100.AbsoluteSize.X * 0.5, 0.5, 0)
v110.Parent = vu100
local vu111 = vu78("Frame", {
    Name = "BackgroundOverlay",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0.98, 0, 0.16, 0),
    BackgroundTransparency = 1,
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0,
    ZIndex = 8
})
vu111.Parent = vu99
vu78("UICorner", {
    CornerRadius = UDim.new(0.14, 0)
}).Parent = vu111
local vu112 = vu78("Sound", {
    Name = "IntroSound",
    SoundId = "rbxassetid://" .. tostring(v95),
    Volume = 0.9,
    Looped = false,
    PlayOnRemove = false,
    Parent = vu100
})
local function vu172()
    vu111.BackgroundTransparency = 1
    vu52:Create(vu111, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.6
    }):Play()
    pcall(function()
        vu112:Play()
    end)
    local v113 = TweenInfo.new(vu56, vu66, Enum.EasingDirection.Out)
    local v114 = TweenInfo.new(vu58, vu67, Enum.EasingDirection.In)
    vu100.Position = UDim2.new(- 0.5, 0, 0.5, 0)
    vu100.Rotation = - 45
    local v115, v116, v117 = ipairs(vu105)
    while true do
        local v118
        v117, v118 = v115(v116, v117)
        if v117 == nil then
            break
        end
        v118.Rotation = - 45
    end
    vu108.Rotation = - 45
    vu111.Position = UDim2.new(0.5, - 50, 0.5, 0)
    local vu119 = 8
    local v120 = vu52:Create(vu100, v113, {
        Position = vu65,
        Rotation = vu119
    })
    local v121, v122, v123 = ipairs(vu105)
    local v124 = {}
    while true do
        local v125
        v123, v125 = v121(v122, v123)
        if v123 == nil then
            break
        end
        v124[v123] = vu52:Create(v125, v113, {
            Rotation = vu119
        })
    end
    local v126 = vu52:Create(vu108, v113, {
        Rotation = vu119
    })
    local v127 = vu52:Create(vu108, TweenInfo.new(vu56 * 0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0.99, 0, 0.99, 0)
    })
    v120:Play()
    local v128, v129, v130 = ipairs(v124)
    while true do
        local v131
        v130, v131 = v128(v129, v130)
        if v130 == nil then
            break
        end
        v131:Play()
    end
    v126:Play()
    v127:Play()
    local vu132 = nil
    local vu133 = tick()
    vu132 = vu53.RenderStepped:Connect(function()
        local v134 = tick() - vu133
        if vu56 >= v134 then
            local v135 = math.sin(v134 * 18) * (3 * (1 - v134 / vu56))
            vu100.Rotation = vu119 + v135
            vu108.Rotation = vu119 + v135
            local v136, v137, v138 = ipairs(vu105)
            while true do
                local v139
                v138, v139 = v136(v137, v138)
                if v138 == nil then
                    break
                end
                v139.Rotation = vu119 + v135
            end
        else
            vu132:Disconnect()
        end
    end)
    v120.Completed:Wait()
    local v140 = vu52:Create(vu100, TweenInfo.new(0.18, Enum.EasingStyle.Sine), {
        Rotation = 0
    })
    local v141, v142, v143 = ipairs(vu105)
    local v144 = {}
    while true do
        local v145
        v143, v145 = v141(v142, v143)
        if v143 == nil then
            break
        end
        v144[v143] = vu52:Create(v145, TweenInfo.new(0.18, Enum.EasingStyle.Sine), {
            Rotation = 0
        })
    end
    local v146 = vu52:Create(vu108, TweenInfo.new(0.18, Enum.EasingStyle.Sine), {
        Rotation = 0
    })
    v140:Play()
    local v147, v148, v149 = ipairs(v144)
    while true do
        local v150
        v149, v150 = v147(v148, v149)
        if v149 == nil then
            break
        end
        v150:Play()
    end
    v146:Play()
    v140.Completed:Wait()
    local vu151 = tick()
    vu53.RenderStepped:Connect(function()
        local v152 = tick() - vu151
        if vu57 >= v152 then
            local v153 = math.sin(v152 * 4.5) * 2
            local v154 = 1 + 0.015 * math.sin(v152 * 6.5)
            vu100.Rotation = v153
            vu108.Rotation = v153
            local v155, v156, v157 = ipairs(vu105)
            while true do
                local v158
                v157, v158 = v155(v156, v157)
                if v157 == nil then
                    break
                end
                v158.Rotation = v153
            end
            vu108.Size = UDim2.new(0.95 * v154, 0, 0.95 * v154, 0)
        else
            holdConnection:Disconnect()
        end
    end)
    wait(vu57)
    local v159 = 45
    local v160 = vu52:Create(vu100, v114, {
        Position = UDim2.new(1.5, 0, 0.5, 0),
        Rotation = v159
    })
    local v161, v162, v163 = ipairs(vu105)
    local v164 = {}
    while true do
        local v165
        v163, v165 = v161(v162, v163)
        if v163 == nil then
            break
        end
        v164[v163] = vu52:Create(v165, v114, {
            Rotation = v159
        })
    end
    local v166 = vu52:Create(vu108, v114, {
        Rotation = v159,
        TextTransparency = 1
    })
    local v167 = vu52:Create(vu111, v114, {
        BackgroundTransparency = 1
    })
    v160:Play()
    local v168, v169, v170 = ipairs(v164)
    while true do
        local v171
        v170, v171 = v168(v169, v170)
        if v170 == nil then
            break
        end
        v171:Play()
    end
    v166:Play()
    v167:Play()
    vu52:Create(vu108, TweenInfo.new(vu58 * 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(1.15, 0, 1.15, 0)
    }):Play()
    v160.Completed:Wait()
    pcall(function()
        vu99:Destroy()
    end)
end
local function vu178(p173, p174)
    local vu175 = vu78("TextLabel", {
        Name = "MerebennieNotify",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(0.98, 0, 0.02, 0),
        Size = UDim2.new(0.28, 0, 0.06, 0),
        BackgroundTransparency = 0.15,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        Text = p173,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextScaled = true,
        Font = Enum.Font.Gotham,
        ZIndex = 9999,
        Parent = vu55
    })
    vu78("UICorner", {
        Parent = vu175
    })
    vu175.TextTransparency = 1
    local v176 = vu52:Create(vu175, TweenInfo.new(0.15, Enum.EasingStyle.Sine), {
        TextTransparency = 0,
        BackgroundTransparency = 0.3
    })
    local v177 = vu52:Create(vu175, TweenInfo.new(0.25, Enum.EasingStyle.Sine), {
        TextTransparency = 1,
        BackgroundTransparency = 1
    })
    v176:Play()
    wait(p174 or 1.6)
    v177:Play()
    v177.Completed:Wait()
    pcall(function()
        vu175:Destroy()
    end)
end
local v179, _ = v94(v96)
if v179 then
    spawn(function()
        vu178("Link copied!", 1.6)
    end)
end
spawn(function()
    wait(0.04)
    vu172()
end)