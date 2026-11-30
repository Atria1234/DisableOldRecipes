require("init")

---@param force LuaForce
---@return table<string, boolean>
function DisableOldRecipes.get_disabled_recipes(force)
    storage.disabled_recipes[force.index] = storage.disabled_recipes[force.index] or {}
    return storage.disabled_recipes[force.index]
end

---@param force LuaForce
---@return string[]
function DisableOldRecipes.get_sorted_disabled_recipe_names(force)
    local names = {}
    for recipe_name in pairs(DisableOldRecipes.get_disabled_recipes(force)) do
        table.insert(names, recipe_name)
    end

    table.sort(names)
    return names
end

---@param command CustomCommandData
---@return LuaPlayer | nil
---@return LuaForce | nil
function DisableOldRecipes.get_player_force(command)
    if command.player_index then
        local player = game.get_player(command.player_index)
        if player then
            return player, player.force
        end
    end

    game.print({"recipe-control-error.player-only"})
    return nil, nil
end
