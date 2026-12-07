-- Mod: Fish Farm
-- Prototipo da Entidade: Tanque de Piscicultura (10x8) com Animacao e SFX Customizado

local icon_path = "__fish-farm__/graphics/icons/fish-farm-rework.png"
local animation_layers = {
  {
    filename = "__fish-farm__/graphics/entity/fish-farm-basin-anim.png",
    priority = "high",
    width = 508,
    height = 388,
    frame_count = 72,
    line_length = 9,
    animation_speed = 0.40,
    shift = {0, -0.375},
    scale = 0.5
  },
  {
    filename = "__fish-farm__/graphics/entity/fish-farm-shell.png",
    priority = "high",
    width = 768,
    height = 768,
    repeat_count = 72,
    shift = {0, 0.0},
    scale = 0.5
  },
  {
    filename = "__fish-farm__/graphics/entity/fish-farm-rework-shadow.png",
    priority = "high",
    width = 768,
    height = 768,
    repeat_count = 72,
    shift = {0, 0.0},
    scale = 0.5,
    draw_as_shadow = true
  }
}

data:extend({
  -- Categoria exclusiva de receitas para a piscicultura
  {
    type = "recipe-category",
    name = "fish-farm-breeding"
  },
  -- Entidade assembling-machine
  {
    type = "assembling-machine",
    name = "fish-farm",
    icon = icon_path,
    icon_size = 64,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    minable = {mining_time = 0.8, result = "fish-farm"},
    max_health = 1000,
    corpse = "big-remnants",
    dying_explosion = "massive-explosion",
    collision_box = {{-4.8, -3.8}, {4.8, 3.8}},
    selection_box = {{-5.0, -4.0}, {5.0, 4.0}},
    drawing_box_vertical_extension = 0.5,
    crafting_categories = {"fish-farm-breeding"},
    crafting_speed = 1.0,
    energy_source = {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 0.5 }
    },
    energy_usage = "330kW",
    module_slots = 1,
    allowed_effects = {"consumption", "speed", "pollution"},

    -- Efeito Sonoro Customizado (SFX de agua corrente, aeradores e motor eletrico)
    working_sound = {
      sound = {
        filename = "__fish-farm__/sound/fish-farm-working.ogg",
        volume = 0.65
      },
      idle_sound = {
        filename = "__fish-farm__/sound/fish-farm-working.ogg",
        volume = 0.15
      },
      apparent_volume = 1.5,
      fade_in_ticks = 20,
      fade_out_ticks = 20,
      max_sounds_per_type = 3
    },

    -- 4 conexoes simetricas de canos (2 ao Norte e 2 ao Sul nos espacos 4 e 6 do grid)
    fluid_boxes = {
      {
        production_type = "input",
        pipe_covers = pipecoverspictures(),
        volume = 24000,
        pipe_connections = {
          { flow_direction = "input", direction = defines.direction.north, position = {-1.5, -3.5} },
          { flow_direction = "input", direction = defines.direction.north, position = { 1.5, -3.5} },
          { flow_direction = "input", direction = defines.direction.south, position = {-1.5,  3.5} },
          { flow_direction = "input", direction = defines.direction.south, position = { 1.5,  3.5} }
        }
      }
    },

    -- Graficos calibrados geometricamente: animacao suave de 24 quadros (trabalhando e ociosa)
    graphics_set = {
      animation = {
        layers = animation_layers
      },
      idle_animation = {
        layers = animation_layers
      }
    }
  }
})
