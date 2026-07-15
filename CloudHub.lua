-- // CloudHub - Beautiful Menu (Fixed)
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

local Window = Fluent:CreateWindow({
    Title = "CloudHub",
    SubTitle = "by You",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl
})

-- ==================== Tabs ====================
local Tabs = {
    Home = Window:AddTab({ Title = "Home", Icon = "home" }),
    Scripts = Window:AddTab({ Title = "Scripts", Icon = "scroll" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" }),
}

-- ==================== HOME ====================
Tabs.Home:AddParagraph({
    Title = "Добро пожаловать в CloudHub",
    Content = "Современное меню для твоих скриптов.\nНажми Right Control чтобы скрыть/открыть."
})

Tabs.Home:AddButton({
    Title = "🔥 Запустить NeverChame",
    Description = "Основной скрипт",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/FinikDev631/NeverChame/refs/heads/main/neverchame.lua"))()
        Fluent:Notify({
            Title = "CloudHub",
            Content = "NeverChame загружен!",
            Duration = 5
        })
    end
})

-- ==================== SCRIPTS ====================
Tabs.Scripts:AddButton({
    Title = "NeverChame",
    Description = "Чит от FinikDev",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/FinikDev631/NeverChame/refs/heads/main/neverchame.lua"))()
    end
})

-- Добавляй сюда новые скрипты:
-- Tabs.Scripts:AddButton({ Title = "Название", Description = "Описание", Callback = function() ... end })

-- ==================== SETTINGS ====================
Tabs.Settings:AddButton({
    Title = "Скопировать Discord",
    Description = "Копирует ссылку в буфер",
    Callback = function()
        setclipboard("https://discord.gg/твойсервер")
        Fluent:Notify({ Title = "Готово", Content = "Ссылка скопирована!", Duration = 4 })
    end
})

-- ==================== INIT ====================
Window:SelectTab(1)

Fluent:Notify({
    Title = "CloudHub",
    Content = "Успешно загружен ✅",
    Duration = 6
})

InterfaceManager:SetLibrary(Fluent)
SaveManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
InterfaceManager:SetFolder("CloudHub")
SaveManager:SetFolder("CloudHub/config")
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
SaveManager:LoadAutoloadConfig()

print("CloudHub | Loaded")
