require("init")

---@param command CustomCommandData
local function re_enable_recipe(command)
    local player, force = DisableOldRecipes.get_player_force(command)
    if not player or not force then
        return
    end

    local recipe_name = command.parameter
    if not recipe_name or recipe_name == "" then
        player.print({"recipe-control-error.recipe-name-required"})
        return
    end

    local disabled_recipes = DisableOldRecipes.get_disabled_recipes(force)
    if recipe_name:match("^%d+$") then
        local alias_index = tonumber(recipe_name)
        recipe_name = DisableOldRecipes.get_sorted_disabled_recipe_names(force)[alias_index]
        if not recipe_name then
            player.print({"recipe-control-error.disabled-recipe-alias-not-found"})
            return
        end
    end

    local recipe = force.recipes[recipe_name]
    if not recipe then
        player.print({"recipe-control-error.recipe-not-found", recipe_name})
        return
    end

    if not disabled_recipes[recipe_name] then
        player.print({"recipe-control-error.recipe-not-disabled", recipe_name})
        return
    end

    disabled_recipes[recipe_name] = nil
    recipe.enabled = true
    player.print({"recipe-control-status.recipe-enabled", recipe_name})
end

commands.add_command(
    DisableOldRecipes.command_names.re_enable_recipe,
    {"recipe-control-command.re-enable-help"},
    re_enable_recipe
)
