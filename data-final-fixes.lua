-- Mod: Fish Farm
-- Compatibilidade opcional com Space Exploration (executa após o data-final-fixes do SE)

if not mods["space-exploration"] then return end
if not (data.raw.technology["se-rocket-science-pack"] and data.raw.technology["se-biological-science-pack-1"]) then return end

-- Remove quaisquer níveis extras criados pelo split procedural do SE (6+)
for name, _ in pairs(data.raw.technology) do
  local lvl = tonumber(name:match("^fish%-breeding%-productivity%-(%d+)$"))
  if lvl and lvl >= 6 then
    data.raw.technology[name] = nil
  end
end

local t1 = data.raw.technology["fish-breeding-productivity-1"]
local t2 = data.raw.technology["fish-breeding-productivity-2"]
local t3 = data.raw.technology["fish-breeding-productivity-3"]
local t4 = data.raw.technology["fish-breeding-productivity-4"]
local t5 = data.raw.technology["fish-breeding-productivity-5"]

if t1 then
  t1.prerequisites = {"fish-farm-aquaculture"}
  t1.unit = {
    count = 500,
    time = 60,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1}
    }
  }
end

if t2 then
  t2.prerequisites = {"fish-breeding-productivity-1", "chemical-science-pack"}
  t2.unit = {
    count = 600,
    time = 60,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1}
    }
  }
end

if t3 then
  t3.prerequisites = {"fish-breeding-productivity-2", "se-rocket-science-pack"}
  t3.unit = {
    count = 700,
    time = 60,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"se-rocket-science-pack", 1}
    }
  }
end

if t4 then
  t4.prerequisites = {"fish-breeding-productivity-3", "space-science-pack"}
  t4.unit = {
    count = 800,
    time = 60,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"se-rocket-science-pack", 1},
      {"space-science-pack", 1}
    }
  }
end

if t5 then
  t5.prerequisites = {"fish-breeding-productivity-4", "se-biological-science-pack-1"}
  t5.max_level = "infinite"
  t5.unit = {
    count_formula = "1000*2^(L-5)",
    time = 60,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"se-rocket-science-pack", 1},
      {"space-science-pack", 1},
      {"se-biological-science-pack-1", 1}
    }
  }
end
