-- Mod: Fish Farm
-- Protótipo da Tecnologia: Piscicultura

data:extend({
  {
    type = "technology",
    name = "fish-farm-aquaculture",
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
        recipe = "fish-farm-breeding"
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
  },

  -- Produtividade da Piscicultura (exclusiva para a receita fish-breeding)
  {
    type = "technology",
    name = "fish-breeding-productivity-1",
    icons = util.technology_icon_constant_recipe_productivity("__fish-farm__/graphics/technology/fish-breeding-productivity.png"),
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "fish-farm-breeding",
        change = 0.1
      }
    },
    prerequisites = {"fish-farm-aquaculture"},
    unit = {
      count = 500,
      time = 60,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1}
      }
    },
    upgrade = true
  },
  {
    type = "technology",
    name = "fish-breeding-productivity-2",
    icons = util.technology_icon_constant_recipe_productivity("__fish-farm__/graphics/technology/fish-breeding-productivity.png"),
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "fish-farm-breeding",
        change = 0.1
      }
    },
    prerequisites = {"fish-breeding-productivity-1", "chemical-science-pack"},
    unit = {
      count = 600,
      time = 60,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1}
      }
    },
    upgrade = true
  },
  {
    type = "technology",
    name = "fish-breeding-productivity-3",
    icons = util.technology_icon_constant_recipe_productivity("__fish-farm__/graphics/technology/fish-breeding-productivity.png"),
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "fish-farm-breeding",
        change = 0.1
      }
    },
    prerequisites = {"fish-breeding-productivity-2", "production-science-pack"},
    unit = {
      count = 700,
      time = 60,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1}
      }
    },
    upgrade = true
  },
  {
    type = "technology",
    name = "fish-breeding-productivity-4",
    icons = util.technology_icon_constant_recipe_productivity("__fish-farm__/graphics/technology/fish-breeding-productivity.png"),
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "fish-farm-breeding",
        change = 0.1
      }
    },
    prerequisites = {"fish-breeding-productivity-3", "utility-science-pack"},
    unit = {
      count = 800,
      time = 60,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1},
        {"utility-science-pack", 1}
      }
    },
    upgrade = true
  },
  {
    type = "technology",
    name = "fish-breeding-productivity-5",
    icons = util.technology_icon_constant_recipe_productivity("__fish-farm__/graphics/technology/fish-breeding-productivity.png"),
    effects = {
      {
        type = "change-recipe-productivity",
        recipe = "fish-farm-breeding",
        change = 0.1
      }
    },
    prerequisites = {"fish-breeding-productivity-4", "space-science-pack"},
    unit = {
      count_formula = "1000*2^(L-5)",
      time = 60,
      ingredients = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1},
        {"utility-science-pack", 1},
        {"space-science-pack", 1}
      }
    },
    max_level = "infinite",
    upgrade = true
  }
})
