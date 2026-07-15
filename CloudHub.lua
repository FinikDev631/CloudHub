-- // CloudHub - Beautiful Menu
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

local Window = Fluent:CreateWindow({
    Title = "CloudHub ☁️",
    SubTitle = "by CloudHub Team",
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
    Socials = Window:AddTab({ Title = "Socials", Icon = "link" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" }),
}

-- ==================== HOME ====================
Tabs.Home:AddParagraph({
    Title = "☁️ Добро пожаловать в CloudHub",
    Content = "Современное и красивое меню для твоих скриптов.\n\n• Нажми Right Control чтобы скрыть/открыть меню.\n• Вступай в наш Discord и Telegram!"
})

Tabs.Home:AddButton({
    Title = "🔥 Запустить NeverChame",
    Description = "Основной скрипт (by zynkyy)",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/FinikDev631/NeverChame/refs/heads/main/neverchame.lua"))()
        Fluent:Notify({
            Title = "CloudHub",
            Content = "NeverChame загружен ✅",
            Duration = 5
        })
    end
})

Tabs.Home:AddButton({
    Title = "🔪 Запустить MM2",
    Description = "Murder Mystery 2 (by RuzHub)",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/RuzHub/Roblox/refs/heads/main/Mm2"))()
        Fluent:Notify({
            Title = "CloudHub",
            Content = "MM2 загружен ✅",
            Duration = 5
        })
    end
})

-- ==================== SCRIPTS ====================
Tabs.Scripts:AddParagraph({
    Title = "📜 Список скриптов",
    Content = "Здесь собраны все скрипты от CloudHub и партнёров."
})

Tabs.Scripts:AddButton({
    Title = "NeverChame",
    Description = "Чит от zynkyy",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/FinikDev631/NeverChame/refs/heads/main/neverchame.lua"))()
        Fluent:Notify({
            Title = "NeverChame",
            Content = "Скрипт загружен ✅ (by zynkyy)",
            Duration = 5
        })
    end
})

Tabs.Scripts:AddButton({
    Title = "MM2 (Murder Mystery 2)",
    Description = "Скрипт от RuzHub",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/RuzHub/Roblox/refs/heads/main/Mm2"))()
        Fluent:Notify({
            Title = "MM2",
            Content = "Скрипт загружен ✅ (by RuzHub)",
            Duration = 5
        })
    end
})

-- Добавляй сюда новые скрипты:
-- Tabs.Scripts:AddButton({ Title = "Название", Description = "by Автор", Callback = function() ... end })

-- ==================== SOCIALS ====================
Tabs.Socials:AddParagraph({
    Title = "🌐 Наши соц. сети",
    Content = "Присоединяйся к сообществу CloudHub!\nБудь в курсе всех новостей и обновлений."
})

Tabs.Socials:AddButton({
    Title = "💬 Discord Server",
    Description = "Скопировать ссылку на Discord",
    Callback = function()
        setclipboard("https://discord.gg/WpgR4y7g2Q")
        Fluent:Notify({
            Title = "Discord",
            Content = "Ссылка скопирована в буфер ✅",
            Duration = 4
        })
    end
})

Tabs.Socials:AddButton({
    Title = "📢 Telegram Channel",
    Description = "Скопировать ссылку на Telegram",
    Callback = function()
        setclipboard("https://t.me/CloudHub4")
        Fluent:Notify({
            Title = "Telegram",
            Content = "Ссылка скопирована в буфер ✅",
            Duration = 4
        })
    end
})

Tabs.Socials:AddParagraph({
    Title = "🔗 Ссылки",
    Content = "Discord: https://discord.gg/WpgR4y7g2Q\nTelegram: https://t.me/CloudHub4"
})

-- ==================== CREDITS ====================
Tabs.Settings:AddParagraph({
    Title = "⭐ Credits",
    Content = "☁️ CloudHub — команда разработчиков\n💻 NeverChame — by zynkyy\n🔪 MM2 — by RuzHub\n\nСпасибо, что пользуешься нашим хабом ❤️"
})

-- ==================== INIT ====================
Window:SelectTab(1)

Fluent:Notify({
    Title = "CloudHub ☁️",
    Content = "Успешно загружен! Заходи в Discord и Telegram 🚀",
    Duration = 7
})

InterfaceManager:SetLibrary(Fluent)
SaveManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
InterfaceManager:SetFolder("CloudHub")
SaveManager:SetFolder("CloudHub/config")
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
SaveManager:LoadAutoloadConfig()

print("CloudHub | Loaded ☁️ | NeverChame by zynkyy | MM2 by RuzHub")
