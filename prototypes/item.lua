-- Mod: Fish Farm
-- Protótipo do Item do Edifício

data:extend({
  {
    type = "item",
    name = "fish-farm",
    icon = "__fish-farm__/graphics/icons/fish-farm-rework.png",
    icon_size = 64,
    subgroup = "production-machine",
    order = "f[fish-farm]",
    place_result = "fish-farm",
    stack_size = 10
  }
})
