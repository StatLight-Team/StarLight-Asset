local BaseUrl = "https://raw.githubusercontent.com/StatLight-Team/StarLight-Asset/refs/heads/main/"

-- AntiLag = loadstring(game:HttpGet(BaseUrl .. "Script/AntiLag.luau"))(),
Environment = loadstring(game:HttpGet(BaseUrl .. "Script/Environment.luau"))(),
-- EspLibrary = loadstring(game:HttpGet(BaseUrl .. "Script/EspLibrary.luau"))(),
NotifyLibrary = loadstring(game:HttpGet(BaseUrl .. "Script/NotifyLibrary.luau"))(),
SL_ESP = loadstring(game:HttpGet(BaseUrl .. "Script/SL-ESP.luau"))(),
Init = loadstring(game:HttpGet(BaseUrl .. "Script/init.luau"))()
