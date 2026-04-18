-- [[ BLOX LAB ｜ DOORS HORROR EDITION ]] --
-- [[ DEV: GABRIELRTXROBLOXRTX ]] --
-- [[ COMPATÍVEL COM DELTA / MOBILE ]] --

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "👁️ BLOX LAB | DOORS 👁️",
   LoadingTitle = "CARREGANDO SOBREVIVÊNCIA...",
   LoadingSubtitle = "by GabrielrtxrobloxRtx",
   ConfigurationSaving = { Enabled = true, FolderName = "BloxLabDoors" },
   KeySystem = false
})

-- // VARIÁVEIS DE SERVIÇO // --
local lp = game.Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()

-- // FUNÇÃO DE ESP (VER ITENS/PORTAS) // --
local function CreateESP(obj, cor, nome)
    if obj and not obj:FindFirstChild("Highlight") then
        local hl = Instance.new("Highlight")
        hl.Parent = obj
        hl.FillColor = cor
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.FillTransparency = 0.5
    end
end

-- // TAB: PRINCIPAL // --
local TabMain = Window:CreateTab("Exploração", 4483362458)

TabMain:CreateToggle({
   Name = "ESP de Itens e Portas",
   CurrentValue = false,
   Callback = function(v)
      _G.ESP = v
      task.spawn(function()
         while _G.ESP do
            -- Destaca Chaves e Itens
            for _, item in pairs(workspace:GetDescendants()) do
                if item:IsA("Model") and (item.Name == "Key" or item.Name == "LiveHintBook") then
                    CreateESP(item, Color3.fromRGB(255, 255, 0), "Item")
                elseif item.Name == "Door" and item:FindFirstChild("Door") then
                    CreateESP(item, Color3.fromRGB(0, 255, 0), "Porta")
                end
            end
            task.wait(2)
         end
      end)
   end,
})

TabMain:CreateToggle({
   Name = "Remover Escuridão (Fullbright)",
   CurrentValue = false,
   Callback = function(v)
      if v then
         game.Lighting.Ambient = Color3.fromRGB(255, 255, 255)
         game.Lighting.Brightness = 2
      else
         game.Lighting.Ambient = Color3.fromRGB(0, 0, 0)
         game.Lighting.Brightness = 1
      end
   end,
})

-- // TAB: ENTIDADES (AVISOS) // --
local TabEntity = Window:CreateTab("Entidades", 4483362458)

TabEntity:CreateToggle({
   Name = "Notificador de Rush/Ambush",
   CurrentValue = false,
   Callback = function(v)
      _G.Notifier = v
      workspace.ChildAdded:Connect(function(child)
         if _G.Notifier and (child.Name == "RushMoving" or child.Name == "AmbushMoving") then
            Rayfield:Notify({
               Title = "⚠️ ENTIDADE DETECTADA!",
               Content = child.Name .. " APARECEU! ESCONDA-SE!",
               Duration = 8,
               Image = 4483362458,
            })
         end
      end)
   end,
})

-- // TAB: MOVIMENTO // --
local TabMove = Window:CreateTab("Movimento", 4483362458)

TabMove:CreateSlider({
   Name = "Ajustar Velocidade",
   Range = {16, 45},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(v)
      char.Humanoid.WalkSpeed = v
   end,
})

Rayfield:Notify({
   Title = "BLOX LAB DOORS",
   Content = "Script pronto para uso!",
   Duration = 5,
})
