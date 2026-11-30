DisableOldRecipes = {}

DisableOldRecipes.mod_name = "DisableOldRecipes"

function DisableOldRecipes.prefix_with_mod_name(value)
    return DisableOldRecipes.mod_name .. "__" .. value
end

DisableOldRecipes.hotkey_names = {
    disable_recipe = DisableOldRecipes.prefix_with_mod_name("disable-recipe")
}

DisableOldRecipes.command_names = {
    list_disabled_recipes = "list-disabled-recipes",
    re_enable_recipe = "re-enable-recipe"
}
