-- Mod: Fish Farm
-- Protótipos das Receitas

data:extend({
  -- 1. Receita de Construção do Edifício (Tanque de Piscicultura)
  {
    type = "recipe",
    name = "fish-farm",
    energy_required = 10.0,
    enabled = false, -- Desbloqueado via pesquisa Piscicultura
    ingredients = {
      {type = "item", name = "concrete", amount = 100},
      {type = "item", name = "steel-plate", amount = 25},
      {type = "item", name = "pipe", amount = 50},
      {type = "item", name = "engine-unit", amount = 5},
      {type = "item", name = "raw-fish", amount = 10}
    },
    results = {
      {type = "item", name = "fish-farm", amount = 1}
    }
  },

  -- 2. Receita de Fabricação / Criação de Peixes (dentro da máquina)
  {
    type = "recipe",
    name = "fish-farm-breeding",
    categories = {"fish-farm-breeding"},
    energy_required = 60.0, -- Duração de 1 minuto (60 segundos)
    enabled = false, -- Desbloqueado via pesquisa Piscicultura
    icon = "__fish-farm__/graphics/icons/fish-farm-rework.png",
    icon_size = 64,
    ingredients = {
      {type = "fluid", name = "water", amount = 12000} -- Consome 12.000 de água por ciclo
    },
    results = {
      {type = "item", name = "raw-fish", amount = 6} -- Produz 6 peixes crus por ciclo
    },
    main_product = "raw-fish"
  }
})
