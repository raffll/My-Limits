local self = require("openmw.self")
local types = require("openmw.types")
local ui = require("openmw.ui")
local interfaces = require("openmw.interfaces")
local core = require("openmw.core")
local settings = require("scripts.sptLimits.player.settings")

local L = core.l10n("sptLimits")

local state = {
    trainCount = 0,
    trainLevel = 0,
}

local trainingKeys = {
    trainingLimitEnabled = true,
    trainingLimit = true,
    trainingAutoDisable = true,
    trainingAutoDisableLevel = true,
}

local function blockTrainingWindow()
    core.sendGlobalEvent("sptLimitsTrainBlock", { blocked = true })
end

local function unblockTrainingWindow()
    core.sendGlobalEvent("sptLimitsTrainBlock", { blocked = false })
end

local function isLimitActive()
    if not settings.get("trainingLimitEnabled") then
        return false
    end
    if settings.get("trainingAutoDisable") then
        return types.Actor.stats.level(self).current < settings.get("trainingAutoDisableLevel")
    end
    return true
end

local function applyBlockState()
    if isLimitActive() and state.trainCount >= settings.get("trainingLimit") then
        blockTrainingWindow()
    else
        unblockTrainingWindow()
    end
end

local function checkTrainingLevelReset()
    local level = types.Actor.stats.level(self).current
    if state.trainLevel ~= level then
        state.trainCount = 0
        state.trainLevel = level
        unblockTrainingWindow()
    end
end

interfaces.SkillProgression.addSkillLevelUpHandler(function(skillid, source, options)
    if not settings.get("trainingLimitEnabled") then
        return
    end
    if source == interfaces.SkillProgression.SKILL_INCREASE_SOURCES.Trainer then
        checkTrainingLevelReset()
        if not isLimitActive() then
            state.trainCount = state.trainCount + 1
            return
        end
        if state.trainCount >= settings.get("trainingLimit") then
            ui.showMessage(L("trainLimitReached"))
            return false
        end
        state.trainCount = state.trainCount + 1
        if state.trainCount >= settings.get("trainingLimit") then
            blockTrainingWindow()
        end
    end
end)

local function onSettingChanged(key)
    if trainingKeys[key] then
        applyBlockState()
    end
end

local function onLoad(data)
    if data then
        state.trainCount = data.trainCount or 0
        state.trainLevel = data.trainLevel or types.Actor.stats.level(self).current
    else
        state.trainCount = 0
        state.trainLevel = 0
    end
    applyBlockState()
end

return {
    state = state,
    onSettingChanged = onSettingChanged,
    onLoad = onLoad,
    checkTrainingLevelReset = checkTrainingLevelReset,
}
