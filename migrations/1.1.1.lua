for _, force in pairs(game.forces) do
  local tech = force.technologies["fish-farm-aquaculture"]
  if tech and tech.researched then
    force.reset_technology_effects()
  end
end

for _, surface in pairs(game.surfaces) do
  for _, entity in pairs(surface.find_entities_filtered{name = "fish-farm"}) do
    if entity.valid and entity.get_recipe() == nil then
      entity.set_recipe("fish-farm-breeding")
    end
  end
end
