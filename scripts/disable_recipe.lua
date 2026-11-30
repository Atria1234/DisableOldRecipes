require("init")

---@param event EventData.CustomInputEvent
local function disable_recipe(event)
    local player = game.get_player(event.player_index)
    local selected_prototype = event.selected_prototype
    if not player or not selected_prototype or selected_prototype.base_type ~= "recipe" then
        return
    end

    local recipe_name = selected_prototype.name
    local recipe = player.force.recipes[recipe_name]
    if not recipe then
        return
    end

    local disabled_recipes = DisableOldRecipes.get_disabled_recipes(player.force)
    disabled_recipes[recipe_name] = true
    recipe.enabled = false
    player.print({"recipe-control-status.recipe-disabled", recipe_name})
end

script.on_event(DisableOldRecipes.hotkey_names.disable_recipe, disable_recipe)
