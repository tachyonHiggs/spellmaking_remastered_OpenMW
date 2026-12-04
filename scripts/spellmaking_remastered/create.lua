local world = require('openmw.world')
local types = require('openmw.types')
local core = require('openmw.core')
local util = require('openmw.util')
local storage = require('openmw.storage')

local function create_spell(data)

end

-- NOTE: If player is passed in, will instead remove the count of gold. For NPC's, will set gold
local function set_actor_gold(data)
    local actor = data.actor
    local count = data.count
    local is_player = data.is_player

    if debug then
        print("create: " .. "Setting actor: ".. actor)
        print("create: " .. "To gold count: ".. count)
    end
    if is_player then
        local payment = types.Actor.inventory(actor):find("gold_001")
        if payment then
            payment:remove(count)
        end
    else
        types.Actor.setBarterGold(actor, count)
    end
    
end

return {
    eventHandlers = {
        create_spell = create_spell,
        set_actor_gold = set_actor_gold,
    }
}