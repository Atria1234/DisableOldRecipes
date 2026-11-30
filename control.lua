require("init")
require("control_init")

---@param force LuaForce
local function apply_disabled_recipes(force)
    local disabled_recipes = storage.disabled_recipes[force.index]
    if not disabled_recipes then
        return
    end

    for recipe_name in pairs(disabled_recipes) do
        local recipe = force.recipes[recipe_name]
        if recipe then
            recipe.enabled = false
        end
    end
end

local function ensure_storage()
    storage.disabled_recipes = storage.disabled_recipes or {}
end

local function on_configuration_changed()
    ensure_storage()
    for _, force in pairs(game.forces) do
        apply_disabled_recipes(force)
    end
end

---@param event EventData.on_research_finished
local function on_research_finished(event)
    apply_disabled_recipes(event.research.force)
end

---@param event EventData.on_research_reversed
local function on_research_reversed(event)
    apply_disabled_recipes(event.research.force)
end

---@param event EventData.on_force_reset | EventData.on_technology_effects_reset
local function on_force_recipe_state_reset(event)
    apply_disabled_recipes(event.force)
end

script.on_init(ensure_storage)
script.on_configuration_changed(on_configuration_changed)
script.on_event(defines.events.on_research_finished, on_research_finished)
script.on_event(defines.events.on_research_reversed, on_research_reversed)
script.on_event(defines.events.on_force_reset, on_force_recipe_state_reset)
script.on_event(defines.events.on_technology_effects_reset, on_force_recipe_state_reset)

require("scripts.list_disabled_recipes")
require("scripts.re_enable_recipe")
require("scripts.disable_recipe")
