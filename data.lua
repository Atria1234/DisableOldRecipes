require("init")

data:extend({
    {
        type = "custom-input",
        name = DisableOldRecipes.hotkey_names.disable_recipe,
        order = "a[recipe]-a[disable]",
        key_sequence = "",
        consuming = "game-only",
        include_selected_prototype = true
    }
})
