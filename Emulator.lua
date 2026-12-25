local Emu = {}

local expected = {
    ["Emulator"] = true,

    ["read_bytes"] = true,
    ["read_u32"] = true,
    ["read_u16"] = true,
    ["read_u8"] = true,

    ["write_bytes"] = true,
    ["write_u32"] = true,
    ["write_u16"] = true,
    ["write_u8"] = true,

    ["text"] = true,

    ["is_key_down"] = true,

    ["on_start"] = true,
    ["on_end"] = true,
    ["on_draw"] = true,
    ["on_exit"] = true,
}

------------------
-- Key names (accepts the names from either emulator)
------------------
local key_aliases = {
    ["numpad*"] = "keypadmultiply",
    ["numpad+"] = "keypadadd",
    ["numpad-"] = "keypadsubtract",
    ["numpad."] = "keypaddecimal",
    ["numpad/"] = "keypaddivide",

    plus  = "equals",
    tilde = "backtick",
    quote = "apostrophe",

    ctrl = "control", 
    leftctrl = "control", 
    rightctrl = "control",

    leftshift = "shift", 
    rightshift = "shift",
    leftalt = "alt", 
    rightalt = "alt",
}
for i = 0, 9 do
    key_aliases["numpad" .. i] = "keypad" .. i
    key_aliases["number" .. i] = tostring(i)
end

local function normalize_key(name)
    name = name:lower()
    return key_aliases[name] or name
end

-- Normalize the key name on both ends before comparison.
Emu.is_key_down = function(name)
    local wanted = normalize_key(name)
    for key, value in pairs(input.get()) do
        if value == true and normalize_key(key) == wanted then
            return true
        end
    end
    return false
end

------------------
-- BizHawk
------------------
if bizstring then
    Emu.Emulator = "Bizhawk"

    Emu.read_bytes = memory.read_bytes_as_array
    Emu.read_u32 = memory.read_u32_le
    Emu.read_u16 = memory.read_u16_le
    Emu.read_u8 = memory.read_u8

    Emu.write_bytes = memory.write_bytes_as_array
    Emu.write_u32 = memory.write_u32_le
    Emu.write_u16 = memory.write_u16_le
    Emu.write_u8 = memory.write_u8

    Emu.text = gui.drawText

    Emu.on_start = event.onframestart
    Emu.on_end = event.onframeend
    Emu.on_draw = event.onframeend -- BizHawk lacks a dedicated draw hook.
    Emu.on_exit = event.onexit

------------------
-- DeSmuME
------------------
elseif emu.registerafter then
    Emu.Emulator = "DeSmuME"

    Emu.read_bytes = memory.readbyterange
    Emu.read_u32 = memory.readdword
    Emu.read_u16 = memory.readword
    Emu.read_u8 = memory.readbyte

    Emu.write_bytes = function(addr, bytes)
        for i = 1, #bytes do
            Emu.write_u8(addr + i - 1, bytes[i])
        end
    end
    Emu.write_u32 = memory.writedword
    Emu.write_u16 = memory.writeword
    Emu.write_u8 = memory.writebyte

    Emu.text = gui.text

    Emu.on_start = emu.registerbefore
    Emu.on_end = emu.registerafter
    Emu.on_draw = gui.register
    Emu.on_exit = emu.registerexit

------------------
-- Verify and return
------------------
else
    error("Unsupported emulator.")
end
for k, _ in pairs(Emu) do
    if not expected[k] then
        error("Emu has an unexpected function: " .. k)
    end
end
for k, _ in pairs(expected) do
    if not Emu[k] then
        error("Emu lacks an expected function: " .. k)
    end
end

return Emu