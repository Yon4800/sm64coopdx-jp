-- name: Minecraft Skin
-- description: Minecraft 64x64 / 64x32 スキンを自動判別で割り当てられるMod（マルチプレイ・途中変更対応）\n\n使い方:\n・ポーズメニューの「Mod設定」またはチャット /mcskin でいつでも切り替え可能\n・textures/ フォルダに 64x64 または 64x32 の PNG を置けば /mcskin <ファイル名> で使用できます\n・マルチプレイではプレイヤーごとに別々のスキンを表示・同期できます

local NUM_SLOTS = 8
local E_MODELS_MC64 = {}
local E_MODELS_MC32 = {}
for i = 0, NUM_SLOTS - 1 do
    E_MODELS_MC64[i] = smlua_model_util_get_id("mc_player_" .. i .. "_geo")
    E_MODELS_MC32[i] = smlua_model_util_get_id("mc_player32_" .. i .. "_geo")
end

local PRESET_SKINS = {
    "mc_default",
    "mc_alex",
    "mc_creeper",
    "mc_enderman",
    "mc_classic_64x32",
}

local gLocalEnabled = true
local gLocalSkin = "mc_default"
local gPresetIndex = 1

-- Track applied skin & format ("64" or "32") per slot
local sAppliedSlotSkin = {}
local sAppliedSlotIs32 = {}

local function get_player_slot(localIndex)
    local globalIdx = network_global_index_from_local(localIndex)
    if globalIdx == nil or globalIdx < 0 then
        globalIdx = localIndex
    end
    return globalIdx % NUM_SLOTS
end

local function is_classic_64x32(tex)
    if tex == nil or tex.height == nil or tex.height == 0 then
        return false
    end
    -- 64x32 (or any 2:1 classic ratio like 128x64)
    return tex.width == tex.height * 2
end

local function apply_slot_skin(slot, skinName)
    if sAppliedSlotSkin[slot] == skinName then
        return sAppliedSlotIs32[slot] or false
    end
    local target64 = "mc_skin_tex_" .. slot
    local target32 = "mc_skin32_tex_" .. slot

    if skinName == nil or skinName == "" or skinName == "mc_default" then
        texture_override_reset(target64)
        texture_override_reset(target32)
        sAppliedSlotSkin[slot] = "mc_default"
        sAppliedSlotIs32[slot] = false
        return false
    end

    local tex = get_texture_info(skinName)
    if tex == nil then
        texture_override_reset(target64)
        texture_override_reset(target32)
        sAppliedSlotSkin[slot] = skinName
        sAppliedSlotIs32[slot] = false
        return false
    end

    local is32 = is_classic_64x32(tex)
    if is32 then
        texture_override_set(target32, tex)
    else
        texture_override_set(target64, tex)
    end
    sAppliedSlotSkin[slot] = skinName
    sAppliedSlotIs32[slot] = is32
    return is32
end

local function set_local_skin(skinName)
    skinName = skinName:gsub("%.png$", "")
    local tex = nil
    if skinName ~= "mc_default" then
        tex = get_texture_info(skinName)
        if tex == nil then
            djui_chat_message_create("\\#ff8080\\[Minecraft Skin] テクスチャが見つかりません: " .. tostring(skinName))
            djui_chat_message_create("textures/" .. tostring(skinName) .. ".png を配置してください。")
            return false
        end
    end
    gLocalSkin = skinName
    gLocalEnabled = true
    gPlayerSyncTable[0].mcSkin = gLocalSkin
    gPlayerSyncTable[0].mcEnabled = true
    local fmtLabel = (tex ~= nil and is_classic_64x32(tex)) and "64x32" or "64x64"
    djui_chat_message_create("\\#80ff80\\[Minecraft Skin] スキンを変更しました: " .. gLocalSkin .. " (" .. fmtLabel .. ")")
    return true
end

local function on_mario_update(m)
    local idx = m.playerIndex
    if idx == 0 then
        if gPlayerSyncTable[0].mcEnabled == nil then
            gPlayerSyncTable[0].mcEnabled = gLocalEnabled
        end
        if gPlayerSyncTable[0].mcSkin == nil then
            gPlayerSyncTable[0].mcSkin = gLocalSkin
        end
    end

    if gPlayerSyncTable[idx].mcEnabled then
        local slot = get_player_slot(idx)
        local skinName = gPlayerSyncTable[idx].mcSkin or "mc_default"
        local is32 = apply_slot_skin(slot, skinName)
        obj_set_model_extended(m.marioObj, is32 and E_MODELS_MC32[slot] or E_MODELS_MC64[slot])
    end
end

local function on_mcskin_command(msg)
    local arg = msg:match("^%s*(.-)%s*$")
    if arg == "" then
        djui_chat_message_create("\\#80ff80\\[Minecraft Skin] 現在: " .. (gLocalEnabled and ("ON (" .. gLocalSkin .. ")") or "OFF"))
        djui_chat_message_create("使い方: /mcskin <名前> | list | on | off | reset")
        return true
    end

    if arg == "list" then
        djui_chat_message_create("\\#80ffff\\[Minecraft Skin] 同梱スキン: " .. table.concat(PRESET_SKINS, ", "))
        djui_chat_message_create("自作スキン(64x64 / 64x32両対応)は textures/<名前>.png に置いて /mcskin <名前> で適用できます。")
        return true
    elseif arg == "on" then
        gLocalEnabled = true
        gPlayerSyncTable[0].mcEnabled = true
        djui_chat_message_create("\\#80ff80\\[Minecraft Skin] ON にしました。")
        return true
    elseif arg == "off" then
        gLocalEnabled = false
        gPlayerSyncTable[0].mcEnabled = false
        obj_set_model_extended(gMarioStates[0].marioObj, E_MODEL_MARIO)
        djui_chat_message_create("\\#ffff80\\[Minecraft Skin] OFF にしました。")
        return true
    elseif arg == "reset" or arg == "default" then
        set_local_skin("mc_default")
        return true
    end

    set_local_skin(arg)
    return true
end

hook_mod_menu_checkbox("Minecraft Skin ON", true, function(_, value)
    gLocalEnabled = value
    gPlayerSyncTable[0].mcEnabled = value
    if not value then
        obj_set_model_extended(gMarioStates[0].marioObj, E_MODEL_MARIO)
    end
end)

hook_mod_menu_button("スキン切替 (次へ)", function()
    gPresetIndex = (gPresetIndex % #PRESET_SKINS) + 1
    set_local_skin(PRESET_SKINS[gPresetIndex])
end)

hook_event(HOOK_MARIO_UPDATE, on_mario_update)
hook_chat_command("mcskin", "[<名前>|list|on|off|reset] Minecraftスキンを変更します (64x64 / 64x32自動判別)", on_mcskin_command)
