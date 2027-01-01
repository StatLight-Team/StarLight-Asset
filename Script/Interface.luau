local UIX, RUN = ...
RUN = RUN or "CrystalMoon"
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local genv = (getgenv and getgenv()) or _G

if type(genv[RUN]) == "table" and genv[RUN].Interface and genv[RUN].Interface.Library then
    return genv[RUN].Interface.Lib
end

local REPO = "https://raw.githubusercontent.com/StatLight-Team/Obsidian/main/"
local CACHE = tostring(os.time())
local function Asset(p) return REPO .. p .. "?v=" .. CACHE end

if genv.__obsidian_lib then
    pcall(function() genv.__obsidian_lib:Unload() end)
    genv.__obsidian_lib = nil
end
pcall(function()
    local pg = Players.LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return end
    for _, g in ipairs(pg:GetChildren()) do
        local n = g.Name
        if n:sub(1, 12) == "CrystalMoon_" or n == "cm_menu" or n:sub(1, 8) == "Obsidian" then
            g:Destroy()
        end
    end
end)

local function fetch(file)
    local ok, res = pcall(function() return loadstring(game:HttpGet(Asset(file)))() end)
    if not ok or res == nil then
        error("Obsidian: failed to load " .. file .. ": " .. tostring(res), 0)
    end
    return res
end

local Library      = fetch("Library.lua")
local ThemeManager = fetch("addons/ThemeManager.lua")
local SaveManager  = fetch("addons/SaveManager.lua")

genv.__obsidian_lib   = Library
genv.__obsidian_theme = ThemeManager
genv.__obsidian_save  = SaveManager

Library:OnUnload(function()
    if genv.__obsidian_lib ~= Library then return end
    genv.__obsidian_lib   = nil
    genv.__obsidian_theme = nil
    genv.__obsidian_save  = nil
    genv[RUN .. "_run"]   = nil
    if genv[RUN .. "_privDestroy"] then pcall(genv[RUN .. "_privDestroy"]) end
    if type(genv[RUN]) == "table" and genv[RUN].Interface and genv[RUN].Interface.Library == Library then
        genv[RUN].Interface = nil
    end
end)

ThemeManager.BuiltInThemes = {
    ["Default"]      = { 1,  { FontColor="ffffff", MainColor="1c1c1c", AccentColor="0055ff", BackgroundColor="141414", OutlineColor="323232" } },
    ["BBot"]         = { 2,  { FontColor="ffffff", MainColor="1e1e1e", AccentColor="7e48a3", BackgroundColor="232323", OutlineColor="141414" } },
    ["Fatality"]     = { 3,  { FontColor="ffffff", MainColor="1e1842", AccentColor="c50754", BackgroundColor="191335", OutlineColor="3c355d" } },
    ["Jester"]       = { 4,  { FontColor="ffffff", MainColor="242424", AccentColor="db4467", BackgroundColor="1c1c1c", OutlineColor="373737" } },
    ["Mint"]         = { 5,  { FontColor="ffffff", MainColor="242424", AccentColor="3db488", BackgroundColor="1c1c1c", OutlineColor="373737" } },
    ["Tokyo Night"]  = { 6,  { FontColor="ffffff", MainColor="191925", AccentColor="6759b3", BackgroundColor="16161f", OutlineColor="323232" } },
    ["Ubuntu"]       = { 7,  { FontColor="ffffff", MainColor="3e3e3e", AccentColor="e2581e", BackgroundColor="323232", OutlineColor="191919" } },
    ["Quartz"]       = { 8,  { FontColor="ffffff", MainColor="232330", AccentColor="426e87", BackgroundColor="1d1b26", OutlineColor="27232f" } },
    ["Nord"]         = { 9,  { FontColor="eceff4", MainColor="3b4252", AccentColor="88c0d0", BackgroundColor="2e3440", OutlineColor="4c566a" } },
    ["Dracula"]      = { 10, { FontColor="f8f8f2", MainColor="44475a", AccentColor="ff79c6", BackgroundColor="282a36", OutlineColor="6272a4" } },
    ["Monokai"]      = { 11, { FontColor="f8f8f2", MainColor="272822", AccentColor="f92672", BackgroundColor="1e1f1c", OutlineColor="49483e" } },
    ["Gruvbox"]      = { 12, { FontColor="ebdbb2", MainColor="3c3836", AccentColor="fb4934", BackgroundColor="282828", OutlineColor="504945" } },
    ["Solarized"]    = { 13, { FontColor="839496", MainColor="073642", AccentColor="cb4b16", BackgroundColor="002b36", OutlineColor="586e75" } },
    ["Catppuccin"]   = { 14, { FontColor="d9e0ee", MainColor="302d41", AccentColor="f5c2e7", BackgroundColor="1e1e2e", OutlineColor="575268" } },
    ["One Dark"]     = { 15, { FontColor="abb2bf", MainColor="282c34", AccentColor="c678dd", BackgroundColor="21252b", OutlineColor="5c6370" } },
    ["Cyberpunk"]    = { 16, { FontColor="f9f9f9", MainColor="262335", AccentColor="00ff9f", BackgroundColor="1a1a2e", OutlineColor="413c5e" } },
    ["Oceanic Next"] = { 17, { FontColor="d8dee9", MainColor="1b2b34", AccentColor="6699cc", BackgroundColor="16232a", OutlineColor="343d46" } },
    ["Material"]     = { 18, { FontColor="eeffff", MainColor="212121", AccentColor="82aaff", BackgroundColor="151515", OutlineColor="424242" } },
}

local recent = {}

local function safe(cb, ...)
    if type(cb) ~= "function" then return end
    local ok, err = pcall(cb, ...)
    if not ok then warn("[ObsidianUI] " .. tostring(err)) end
end

local function sanitize(s)
    s = tostring(s or ""):gsub("[^%w _%-#]", ""):gsub("^%s+", ""):gsub("%s+$", "")
    return s:sub(1, 24)
end

local function drive(ctl, silent, setter)
    ctl.fired = false
    if silent then ctl.muted = ctl.muted + 1 end
    pcall(setter)
    if silent then ctl.muted = ctl.muted - 1 end
    return ctl.fired
end

local function encodeVal(v)
    if typeof(v) == "Color3" then return { __c3 = { v.R, v.G, v.B } } end
    return v
end

local function decodeVal(v)
    if type(v) == "table" and type(v.__c3) == "table" then
        return Color3.new(v.__c3[1] or 0, v.__c3[2] or 0, v.__c3[3] or 0)
    end
    return v
end

local function P(keys, ...)
    local first = ...
    if type(first) == "table" then return first end
    local args = { ... }
    local o = {}
    for i, k in ipairs(keys) do o[k] = args[i] end
    return o
end

local function finish(obj, el)
    obj.Element = el
    obj.Native  = el
    function obj:SetVisible(v)
        v = v and true or false
        local ok = el and pcall(function() el:SetVisible(v) end)
        if not ok and el and el.Holder then
            pcall(function() el.Holder.Visible = v end)
        end
    end
    function obj:SetDisabled(v)
        if el then pcall(function() el:SetDisabled(v and true or false) end) end
    end
    function obj:Destroy()
        if el then pcall(function() el:Destroy() end) end
    end
    return obj
end

local function fitToggleLabel(el)
    pcall(function()
        local holder = el.Holder
        if not holder then return end
        for _, d in ipairs(holder:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text ~= "" then
                d.TextTruncate = Enum.TextTruncate.AtEnd
                d.TextWrapped = false
                if d.Size.X.Scale >= 0.99 then
                    d.Size = UDim2.new(d.Size.X.Scale, d.Size.X.Offset - 40, d.Size.Y.Scale, d.Size.Y.Offset)
                end
                break
            end
        end
    end)
end

local Lib = {
    Version = "3.1.0",
    Library = Library,
    ThemeManager = ThemeManager,
    SaveManager = SaveManager,
    Native = Library,
    Windows = {},
    Config = {
        ForceCheckbox = false,
        ShowToggleFrameInKeybinds = true,
        ApplyNewElements = true,
        ShowCustomCursor = true,
        AutoLoadConfig = false,
        ToggleKeybind = "RightShift",
        IgnoreIndexes = { "MenuKeybind" },
    },
}
Lib.Sanitize = sanitize

function Lib:ApplyConfig()
    local c = Lib.Config
    Library.ForceCheckbox = c.ForceCheckbox and true or false
    Library.ShowToggleFrameInKeybinds = c.ShowToggleFrameInKeybinds and true or false
    Library.ShowCustomCursor = c.ShowCustomCursor and true or false
    if c.ToggleKeybind and Library.Options and Library.Options.MenuKeybind then
        pcall(function() Library.ToggleKeybind = Library.Options.MenuKeybind end)
    end
end

function Lib:Configure(tbl)
    for k, v in pairs(tbl or {}) do Lib.Config[k] = v end
    Lib:ApplyConfig()
    return self
end

function Lib:SetAutoExecuteToggle(v)
    Lib.AESilent = true
    pcall(function()
        if Library.Toggles.CrystalMoonAutoExecute then
            Library.Toggles.CrystalMoonAutoExecute:SetValue(v and true or false)
        end
    end)
    Lib.AESilent = false
end

function Lib:Notify(a, b, c)
    local o = type(a) == "table" and a or { Title = a, Content = b, Duration = c }
    local title   = tostring(o.Title or "")
    local content = tostring(o.Content or o.Description or "")
    local dur     = o.Duration or o.Time or 3
    local key     = title .. "|" .. content
    local now     = os.clock()
    if recent[key] and recent[key] > now then return end
    recent[key] = now + math.min(dur, 1.5)
    pcall(function()
        Library:Notify({ Title = title, Description = content, Time = dur })
    end)
end

function Lib:NotifySuccess(a, b, c)
    local o = type(a) == "table" and a or { Title = a, Description = b, Time = c }
    pcall(function() Library:NotifySuccess(o) end)
end

function Lib:NotifyWarning(a, b, c)
    local o = type(a) == "table" and a or { Title = a, Description = b, Time = c }
    pcall(function() Library:NotifyWarning(o) end)
end

function Lib:NotifyError(a, b, c)
    local o = type(a) == "table" and a or { Title = a, Description = b, Time = c }
    pcall(function() Library:NotifyError(o) end)
end

function Lib:NotifyInfo(a, b, c)
    local o = type(a) == "table" and a or { Title = a, Description = b, Time = c }
    pcall(function() Library:NotifyInfo(o) end)
end

function Lib.Rich(text, color)
    return string.format('<font color="rgb(%d,%d,%d)">%s</font>',
        math.floor(color.R * 255 + 0.5),
        math.floor(color.G * 255 + 0.5),
        math.floor(color.B * 255 + 0.5),
        tostring(text))
end

function Lib.IsOwnGui(g)
    if not g then return false end
    if g == Library.ScreenGui then return true end
    local n = g.Name
    return n:sub(1, 12) == "CrystalMoon_" or n:sub(1, 8) == "Obsidian"
end

function Lib:Unload() pcall(function() Library:Unload() end) end
function Lib:Toggle(v) pcall(function() Library:Toggle(v) end) end
function Lib:ShowPopup(opts) pcall(function() Library:ShowPopup(opts) end) end
function Lib:CreateLoading(opts) return Library:CreateLoading(opts) end

function Lib.MakeStore(folder, memKey)
    local hasFS = type(writefile) == "function" and type(readfile) == "function"
        and type(listfiles) == "function" and type(delfile) == "function"
        and type(isfolder) == "function" and type(makefolder) == "function"
    local mem = genv[memKey] or { items = {}, auto = nil }
    genv[memKey] = mem
    if hasFS then
        pcall(function()
            local root = folder:match("^([^/]+)")
            if root and not isfolder(root) then makefolder(root) end
            if not isfolder(folder) then makefolder(folder) end
        end)
    end
    local S = { hasFS = hasFS }
    local function path(n) return folder .. "/" .. n .. ".json" end

    function S.list()
        local names = {}
        if hasFS then
            local ok, files = pcall(listfiles, folder)
            if ok and type(files) == "table" then
                for _, f in ipairs(files) do
                    local n = tostring(f):match("([^/\\]+)%.json$")
                    if n then table.insert(names, n) end
                end
            end
        else
            for n in pairs(mem.items) do table.insert(names, n) end
        end
        table.sort(names)
        return names
    end
    function S.exists(n)
        for _, x in ipairs(S.list()) do if x == n then return true end end
        return false
    end
    function S.read(n)
        if not hasFS then return mem.items[n] end
        local ok, raw = pcall(readfile, path(n))
        if not ok or type(raw) ~= "string" then return nil end
        local ok2, d = pcall(function() return HttpService:JSONDecode(raw) end)
        if ok2 and type(d) == "table" then return d end
        return nil
    end
    function S.write(n, t)
        if not hasFS then mem.items[n] = t; return true end
        return (pcall(function() writefile(path(n), HttpService:JSONEncode(t)) end))
    end
    function S.delete(n)
        if not hasFS then mem.items[n] = nil; return true end
        return (pcall(delfile, path(n)))
    end
    function S.getAuto()
        if not hasFS then return mem.auto end
        local ok, raw = pcall(readfile, folder .. "/_autoload.txt")
        if ok and type(raw) == "string" then
            local n = raw:match("^%s*(.-)%s*$")
            if n and n ~= "" then return n end
        end
        return nil
    end
    function S.setAuto(n)
        if not hasFS then mem.auto = n; return end
        pcall(writefile, folder .. "/_autoload.txt", n or "")
    end
    return S
end

local Window = {}
Window.__index = Window
local Tab = {}
Tab.__index = Tab
local Section = {}
Section.__index = Section

function Window:_index(flag)
    self._uid = (self._uid or 0) + 1
    if flag and not Library.Options[flag] and not Library.Toggles[flag] then
        return flag
    end
    return (flag or "el") .. "_" .. self._uid
end

function Section:_break()
    if self._grid then self._grid.pending = nil end
end

function Section:_reg(flag, obj)
    if flag then self.Window.Flags[flag] = obj end
end

function Section:AddLabel(...)
    self:_break()
    local o = P({ "Text" }, ...)
    local text = tostring(o.Text or "")
    local el = self.Native:AddLabel({ Text = text, DoesWrap = true })
    pcall(function() el.TextLabel.RichText = true end)
    local obj = {}
    function obj:SetText(t)
        text = tostring(t)
        pcall(function() el:SetText(text) end)
    end
    function obj:Get() return text end
    function obj:Set(t) obj:SetText(t) end
    return finish(obj, el)
end

function Section:AddParagraph(...)
    self:_break()
    local o = P({ "Title", "Content" }, ...)
    local title, content = tostring(o.Title or ""), tostring(o.Content or "")
    local function compose()
        if title == "" then return content end
        if content == "" then return "<b>" .. title .. "</b>" end
        return "<b>" .. title .. "</b>\n" .. content
    end
    local el = self.Native:AddLabel({ Text = compose(), DoesWrap = true })
    pcall(function() el.TextLabel.RichText = true end)
    local obj = {}
    function obj:SetTitle(x)
        title = tostring(x)
        pcall(function() el:SetText(compose()) end)
    end
    function obj:SetContent(x)
        content = tostring(x)
        pcall(function() el:SetText(compose()) end)
    end
    return finish(obj, el)
end

function Section:AddDivider()
    self:_break()
    local el = self.Native:AddDivider()
    return finish({}, el)
end

function Section:AddButton(...)
    local o = P({ "Name", "Callback" }, ...)
    local info = {
        Text         = tostring(o.Name or "Button"),
        Func         = function() safe(o.Callback) end,
        Tooltip      = o.Tooltip,
        Risky        = o.Style == "Danger",
        DoubleClick  = o.DoubleClick == true,
        Disabled     = o.Disabled == true,
        Visible      = o.Visible ~= false,
    }
    local grid = self._grid
    local el
    if grid and grid.cols >= 2 and grid.pending then
        el = grid.pending:AddButton(info)
        grid.pending = nil
    else
        el = self.Native:AddButton(info)
        if grid and grid.cols >= 2 then grid.pending = el end
    end
    local obj = {}
    function obj:SetText(t) pcall(function() el:SetText(tostring(t)) end) end
    function obj:SetCallback(cb) o.Callback = cb end
    return finish(obj, el)
end

function Section:AddToggle(...)
    self:_break()
    local o = P({ "Name", "Default", "Callback" }, ...)
    local win   = self.Window
    local state = o.Default == true
    local ctl   = { muted = 0, fired = false }
    local name  = tostring(o.Name or "Toggle")
    local el = self.Native:AddToggle(win:_index(o.Flag), {
        Text             = name,
        Tooltip          = o.Tooltip or (#name > 26 and name or nil),
        DisabledTooltip  = o.DisabledTooltip,
        Default          = state,
        Disabled         = o.Disabled == true,
        Visible          = o.Visible ~= false,
        Risky            = o.Risky == true,
        Callback = function(v)
            state = v and true or false
            ctl.fired = true
            if ctl.muted == 0 then safe(o.Callback, state) end
        end,
    })
    fitToggleLabel(el)
    local obj = { NoSave = o.NoSave }
    function obj:Get() return state end
    function obj:Set(v, silent)
        v = v and true or false
        if v == state then return end
        drive(ctl, silent, function() el:SetValue(v) end)
        state = v
        if not silent and not ctl.fired then safe(o.Callback, state) end
    end
    self:_reg(o.Flag, obj)
    return finish(obj, el)
end

function Section:AddSlider(...)
    self:_break()
    local o = P({ "Name", "Min", "Max", "Default", "Callback" }, ...)
    local win = self.Window
    local min, max = tonumber(o.Min) or 0, tonumber(o.Max) or 100
    if max < min then min, max = max, min end
    local step = tonumber(o.Step) or 1
    local rounding = step >= 1 and 0 or (step >= 0.1 and 1 or 2)
    local value = math.clamp(tonumber(o.Default) or min, min, max)
    local ctl = { muted = 0, fired = false }
    local el = self.Native:AddSlider(win:_index(o.Flag), {
        Text       = tostring(o.Name or "Slider"),
        Default    = value,
        Min        = min,
        Max        = max,
        Rounding   = rounding,
        Suffix     = o.Suffix and tostring(o.Suffix) or nil,
        Compact    = o.Compact,
        HideMax    = o.HideMax,
        Tooltip    = o.Tooltip,
        DisabledTooltip = o.DisabledTooltip,
        Disabled   = o.Disabled == true,
        Visible    = o.Visible ~= false,
        FormatDisplayValue = o.FormatDisplayValue,
        Callback = function(v)
            value = v
            ctl.fired = true
            if ctl.muted == 0 then safe(o.Callback, v) end
        end,
    })
    local obj = { NoSave = o.NoSave }
    function obj:Get() return value end
    function obj:Set(v, silent)
        local n = tonumber(v)
        if not n then return end
        n = math.clamp(n, min, max)
        drive(ctl, silent, function() el:SetValue(n) end)
        value = n
        if not silent and not ctl.fired then safe(o.Callback, n) end
    end
    self:_reg(o.Flag, obj)
    return finish(obj, el)
end

function Section:AddInput(...)
    self:_break()
    local o = P({ "Name", "Default", "Callback" }, ...)
    local win = self.Window
    local value = tostring(o.Default or "")
    local ctl = { muted = 0, fired = false }
    local el = self.Native:AddInput(win:_index(o.Flag), {
        Text             = tostring(o.Name or "Input"),
        Default          = value,
        Numeric          = o.Numeric == true,
        Finished         = o.Finished == true,
        ClearTextOnFocus = o.ClearOnFocus == true,
        Placeholder      = o.Placeholder and tostring(o.Placeholder) or nil,
        Tooltip          = o.Tooltip,
        DisabledTooltip  = o.DisabledTooltip,
        Disabled         = o.Disabled == true,
        Visible          = o.Visible ~= false,
        MaxLength        = o.MaxLength,
        Callback = function(v)
            value = tostring(v or "")
            ctl.fired = true
            if ctl.muted == 0 then safe(o.Callback, value, true) end
        end,
    })
    local box
    pcall(function()
        local holder = el.Holder or el.Textbox
        if not holder then return end
        for _, d in ipairs(holder:GetDescendants()) do
            if d:IsA("TextBox") then box = d break end
        end
        if not box and holder:IsA("TextBox") then box = holder end
    end)
    local obj = { NoSave = o.NoSave }
    function obj:Get()
        if box and box.Parent then
            value = tostring(box.Text or "")
        end
        return value
    end
    function obj:Set(v, silent)
        local s = tostring(v or "")
        drive(ctl, silent, function() el:SetValue(s) end)
        value = s
        if not silent and not ctl.fired then safe(o.Callback, s, false) end
    end
    self:_reg(o.Flag, obj)
    return finish(obj, el)
end

function Section:AddDropdown(...)
    self:_break()
    local o = P({ "Name", "Options", "Default", "Callback" }, ...)
    local win = self.Window

    local opts = o.Options or o.Values or {}
    local list = {}
    if #opts > 0 then
        list = opts
    else
        for k in pairs(opts) do list[#list + 1] = k end
        table.sort(list)
    end

    local map, strs = {}, {}
    local function rebuild(arr)
        map, strs = {}, {}
        for i, v in ipairs(type(arr) == "table" and arr or {}) do
            local s = tostring(v)
            strs[i] = s
            map[s] = v
        end
    end
    rebuild(list)

    local searchable = o.Searchable
    if searchable == nil then searchable = #strs > 8 end

    local value, defStr
    if o.Default ~= nil and map[tostring(o.Default)] ~= nil then
        defStr = tostring(o.Default)
        value  = map[defStr]
    end

    local ctl = { muted = 0, fired = false }
    local el = self.Native:AddDropdown(win:_index(o.Flag), {
        Text       = tostring(o.Name or "Dropdown"),
        Values     = strs,
        Default    = defStr,
        Multi      = o.Multi == true,
        Searchable = searchable == true,
        Tooltip    = o.Tooltip,
        DisabledTooltip = o.DisabledTooltip,
        Disabled   = o.Disabled == true,
        Visible    = o.Visible ~= false,
        SpecialType = o.SpecialType,
        ExcludeLocalPlayer = o.ExcludeLocalPlayer,
        DisabledValues     = o.DisabledValues,
        MaxVisibleDropdownItems = o.MaxVisibleDropdownItems,
        CardDropdown       = o.CardDropdown == true,
        CardHeight         = o.CardHeight,
        ValueImages        = o.ValueImages,
        Cards              = o.Cards,
        FormatDisplayValue = o.FormatDisplayValue,
        Callback = function(s)
            value = s ~= nil and map[tostring(s)] or nil
            ctl.fired = true
            if ctl.muted == 0 and value ~= nil then safe(o.Callback, value) end
        end,
    })
    local obj = { NoSave = o.NoSave }
    function obj:Get() return value end
    function obj:Set(v, silent)
        local s = v ~= nil and tostring(v) or nil
        if s ~= nil and map[s] == nil then s = nil end
        if s == nil then
            value = nil
            drive(ctl, true, function() el:SetValue(nil) end)
            return
        end
        drive(ctl, silent, function() el:SetValue(s) end)
        value = map[s]
        if not silent and not ctl.fired then safe(o.Callback, value) end
    end
    function obj:SetOptions(arr)
        rebuild(arr)
        local keep = value ~= nil and map[tostring(value)] ~= nil
        pcall(function() el:SetValues(strs) end)
        if keep then
            drive(ctl, true, function() el:SetValue(tostring(value)) end)
        else
            value = nil
            drive(ctl, true, function() el:SetValue(nil) end)
        end
    end
    obj.Refresh = obj.SetOptions
    self:_reg(o.Flag, obj)
    return finish(obj, el)
end

function Section:AddKeybind(...)
    self:_break()
    local o = P({ "Name", "Default", "Callback" }, ...)
    local win = self.Window
    local name = tostring(o.Name or "Keybind")
    local lbl = self.Native:AddLabel(name)
    local el = lbl:AddKeyPicker(win:_index(o.Flag), {
        Default = o.Default or "None",
        Mode    = o.Mode or "Press",
        Text    = name,
        NoUI    = o.NoUI == true,
        SyncToggleState = o.SyncToggleState == true,
        ChangedCallback = o.ChangedCallback,
        Callback = function(Value) safe(o.Callback, Value) end,
    })
    local obj = { NoSave = o.NoSave }
    function obj:Get() return el.Value end
    function obj:Set(v)
        pcall(function() el:SetValue({ tostring(v or "None"), el.Mode }) end)
    end
    self:_reg(o.Flag, obj)
    return finish(obj, lbl)
end

function Section:AddGrid(...)
    local o = P({ "Columns", "CellHeight" }, ...)
    local cols = math.max(1, math.floor(tonumber(o.Columns) or 2))
    return setmetatable({
        Window = self.Window,
        Native = self.Native,
        Tab    = self.Tab,
        _grid  = { cols = cols },
    }, Section)
end

function Section:AddGlassPanel(a, b)
    local idx, opts
    if type(a) == "table" then idx, opts = self.Window:_index("glass"), a
    else idx, opts = (a or self.Window:_index("glass")), b or {} end
    return self.Native:AddGlassPanel(idx, opts)
end

function Section:AddLiquidGlassToggle(a, b)
    local idx, opts
    if type(a) == "table" then idx, opts = self.Window:_index("liquid"), a
    else idx, opts = (a or self.Window:_index("liquid")), b or {} end
    return self.Native:AddLiquidGlassToggle(idx, opts)
end

function Section:AddLiquidGlassButton(opts)
    return self.Native:AddLiquidGlassButton(opts or {})
end

function Section:AddShinyButton(opts)
    return self.Native:AddShinyButton(opts or {})
end

function Section:AddCard(opts)
    if self.Native.AddCard then return self.Native:AddCard(opts or {}) end
    if self.Tab and self.Tab.Native and self.Tab.Native.AddCard then
        return self.Tab.Native:AddCard(opts or {})
    end
end

function Tab:AddSection(title, opts)
    opts = opts or {}
    self._count = (self._count or 0) + 1
    local info = {
        Side = opts.Side or self._side or ((self._count % 2 == 1) and "Left" or "Right"),
        Name = (title and title ~= "") and tostring(title) or self.Name,
    }
    if opts.Collapsed == true then info.Collapsed = true end
    local box = self.Native:AddGroupbox(info)
    return setmetatable({
        Window = self.Window,
        Native = box,
        Tab    = self,
    }, Section)
end

function Tab:_default()
    if not self._def then self._def = self:AddSection(nil) end
    return self._def
end

for _, name in ipairs({
    "AddLabel", "AddParagraph", "AddDivider", "AddButton", "AddToggle", "AddSlider",
    "AddInput", "AddDropdown", "AddKeybind", "AddGrid",
    "AddGlassPanel", "AddLiquidGlassToggle", "AddLiquidGlassButton", "AddShinyButton", "AddCard",
}) do
    Tab[name] = function(self, ...)
        return Section[name](self:_default(), ...)
    end
end

function Tab:AddCard(opts)
    if self.Native.addcard then return self.Native:addcard(opts or {}) end
    if self.Native.AddCard then return self.Native:AddCard(opts or {}) end
end

function Window:AddTab(name, opts)
    if type(opts) == "string" then opts = { Icon = opts } end
    opts = opts or {}
    local nativeTab = self.Native:AddTab(tostring(name), opts.Icon)
    local tab = setmetatable({
        Window = self,
        Name   = tostring(name),
        _count = 0,
        Native = nativeTab,
    }, Tab)
    table.insert(self.Tabs, tab)
    return tab
end

function Window:AddSettingsTab(name, opts)
    opts = type(opts) == "table" and opts or {}
    local win = self
    local tab = self:AddTab(name or "Settings", { Icon = "settings" })

    local menu = tab:AddSection("Interface", { Side = "Left" })
    menu:AddToggle("KeybindMenuOpen", {
        Default  = Library.KeybindFrame.Visible,
        Text     = "Open Keybind Menu",
        Callback = function(v) Library.KeybindFrame.Visible = v end,
    })
    menu:AddToggle("ShowCustomCursor", {
        Default  = Lib.Config.ShowCustomCursor,
        Text     = "Custom Cursor",
        Callback = function(v) Library.ShowCustomCursor = v end,
    })
    menu:AddDropdown("NotificationSide", {
        Values   = { "Left", "Right" },
        Default  = "Right",
        Text     = "Notification Side",
        Callback = function(v) Library:SetNotifySide(v) end,
    })
    menu:AddDropdown("DPIDropdown", {
        Values   = { "75%", "100%", "125%", "150%", "175%" },
        Default  = "100%",
        Text     = "DPI Scale",
        Callback = function(v)
            local dpi = tonumber(tostring(v):gsub("%%", ""))
            if dpi then Library:SetDPIScale(dpi) end
        end,
    })
    menu:AddDivider()
    menu:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
        Default = Lib.Config.ToggleKeybind, NoUI = true, Text = "Menu keybind",
    })
    Library.ToggleKeybind = Library.Options.MenuKeybind

    menu:AddToggle("CrystalMoonAutoExecute", {
        Text     = "Auto Execute",
        Default  = false,
        Tooltip  = "Reruns the script after every teleport",
        Callback = function(v)
            if Lib.AESilent then return end
            if Lib.OnAutoExecute then Lib.OnAutoExecute(v) end
        end,
    })
    menu:AddDivider()
    menu:AddButton({
        Text     = "Unload",
        Callback = function() Library:Unload() end,
    })

    pcall(function()
        ThemeManager:SetLibrary(Library)
        ThemeManager:SetFolder(win.ConfigFolder)
        ThemeManager:ApplyToTab(tab.Native)
    end)

    if not win._saveBuilt then
        pcall(function()
            SaveManager:SetLibrary(Library)
            SaveManager:IgnoreThemeSettings()
            SaveManager:SetIgnoreIndexes(Lib.Config.IgnoreIndexes)
            SaveManager:SetFolder(win.ConfigFolder .. "/configs")
            SaveManager:BuildConfigSection(tab.Native)
        end)
        win._saveBuilt = true
    end

    if Lib.Config.AutoLoadConfig then
        pcall(function() SaveManager:LoadAutoloadConfig() end)
    end

    tab._side = "Right"
    return tab
end

function Window:SetLoadOrder(list)
    self._loadLast = type(list) == "table" and list or {}
end

function Window:Notify(a, b, c) Lib:Notify(a, b, c) end
function Window:Toggle(v) pcall(function() Library:Toggle(v) end) end
function Window:Destroy() pcall(function() Library:Unload() end) end
function Window:LoadAutoloadConfig()
    pcall(function() SaveManager:LoadAutoloadConfig() end)
end

function Lib:CreateWindow(a, b)
    local o = type(a) == "table" and a or { Title = a, Subtitle = b }
    local self = setmetatable({}, Window)
    self.Title        = tostring(o.Title or "Window")
    self.Subtitle     = tostring(o.Subtitle or "")
    self.ConfigFolder = tostring(o.ConfigFolder or "CrystalMoon")
    self.Flags        = {}
    self.Tabs         = {}
    self._uid         = 0
    self._loadLast    = {}

    for _, k in ipairs({
        "ForceCheckbox", "ShowToggleFrameInKeybinds", "ApplyNewElements",
        "ShowCustomCursor", "AutoLoadConfig",
    }) do
        if o[k] ~= nil then Lib.Config[k] = o[k] end
    end
    Lib:ApplyConfig()

    local reserved = {
        ConfigFolder = true, Subtitle = true,
        ForceCheckbox = true, ShowToggleFrameInKeybinds = true,
        ApplyNewElements = true, AutoLoadConfig = true,
    }
    local nativeOpts = {}
    for k, v in pairs(o) do
        if not reserved[k] then nativeOpts[k] = v end
    end
    if nativeOpts.Title == nil then nativeOpts.Title = self.Title end
    if nativeOpts.Footer == nil then nativeOpts.Footer = self.Subtitle end
    if nativeOpts.NotifySide == nil then nativeOpts.NotifySide = "Right" end
    if nativeOpts.ShowCustomCursor == nil then
        nativeOpts.ShowCustomCursor = Lib.Config.ShowCustomCursor
    end
    if nativeOpts.Size == nil then nativeOpts.Size = UDim2.fromOffset(740, 500) end
    if nativeOpts.Center == nil then nativeOpts.Center = true end
    if nativeOpts.AutoShow == nil then nativeOpts.AutoShow = true end

    self.Native = Library:CreateWindow(nativeOpts)
    self.Gui    = Library.ScreenGui

    if Lib.Config.ApplyNewElements then
        pcall(function() Library:ApplyNewElements() end)
    end

    pcall(function()
        for _, d in ipairs(Library.ScreenGui:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text == self.Title then
                d.TextXAlignment = Enum.TextXAlignment.Left
                local parent = d.Parent
                local layout = parent and parent:FindFirstChildWhichIsA("UIListLayout")
                if layout then
                    layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
                    local pad = parent:FindFirstChildWhichIsA("UIPadding")
                        or Instance.new("UIPadding", parent)
                    pad.PaddingLeft = UDim.new(0, 8)
                else
                    d.AnchorPoint = Vector2.new(0, d.AnchorPoint.Y)
                    d.Position = UDim2.new(0, 10, d.Position.Y.Scale, d.Position.Y.Offset)
                end
                break
            end
        end
    end)

    table.insert(Lib.Windows, self)
    return self
end

if type(genv[RUN]) ~= "table" then
    genv[RUN] = {}
end
genv[RUN].Interface = {
    Lib          = Lib,
    Library      = Library,
    SaveManager  = SaveManager,
    ThemeManager = ThemeManager,
    Config       = Lib.Config,
    RepoAsset    = Asset,
    Asset        = Asset,
    Repo         = REPO,
}

return Lib
