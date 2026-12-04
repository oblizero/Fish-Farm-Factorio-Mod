-- Mod: Fish Farm
-- Protótipo da Tecnologia: Piscicultura

data:extend({
  {
    type = "technology",
    name = "fish-breeding",
    icon = "__fish-farm__/graphics/technology/fish-breeding.png",
    icon_size = 256,
    icon_mipmaps = 4,
    prerequisites = {"concrete", "chemical-science-pack"},
    effects = {
      {
        type = "unlock-recipe",
        recipe = "fish-farm"
      },
      {
        type = "unlock-recipe",
        recipe = "fish-breeding"
      }
    },
    unit = {
      count = 50,
      time = 30,
      ingredients = {
        {"automation-science-pack", 6}, -- 50 * 6 = 300 ciência vermelha
        {"logistic-science-pack", 6},   -- 50 * 6 = 300 ciência verde
        {"chemical-science-pack", 1}    -- 50 * 1 = 50 ciência azul
      }
    }
  }
})
