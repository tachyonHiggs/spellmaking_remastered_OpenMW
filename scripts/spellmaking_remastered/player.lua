local I = require('openmw.interfaces')
local storage = require('openmw.storage')

local VERSION = 0.1

-- For the menu settings tab
I.Settings.registerPage ({
    key = 'spellmaking_remastered_page',
    l10n = 'spellmaking_remastered',
    name = 'Spellmaking Remastered',
    description = 'Spellmaking Remastered Description and Settings.\nVersion ' .. VERSION,
})

local function onLoad(data)
    if storage.globalSection("Settings_spellmaking_remastered"):get("enable_spellmaking_remastered") then
        -- Register Window
    end
end

return {
    engineHandlers = {
        onInit = onLoad,
        onLoad = onLoad,
    },
    eventHandlers = {
        UiModeChanged = function(data)
            if data.newMode == 'SpellCreation' then

                if storage.globalSection("Settings_spellmaking_remastered"):get("enable_spellmaking_remastered") then 
                    -- This handles displaying the actual UI depending on which one is appropiate
                    print("data.newMode: ", data.newMode)
                    
                end
                
            end

        end,
    }
}
