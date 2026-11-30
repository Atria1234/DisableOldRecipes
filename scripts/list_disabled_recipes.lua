require("init")

---@param command CustomCommandData
local function list_disabled_recipes(command)
    local player, force = DisableOldRecipes.get_player_force(command)
    if not player or not force then
        return
    end

    local recipe_names = DisableOldRecipes.get_sorted_disabled_recipe_names(force)
    if table_size(recipe_names) == 0 then
        player.print({"recipe-control-status.no-disabled-recipes"})
        return
    end

    player.print({"recipe-control-status.disabled-recipe-aliases"})
    for index, recipe_name in ipairs(recipe_names) do
        player.print(index .. " " .. recipe_name)
    end
end

commands.add_command(
    DisableOldRecipes.command_names.list_disabled_recipes,
    {"recipe-control-command.list-disabled-help"},
    list_disabled_recipes
)
