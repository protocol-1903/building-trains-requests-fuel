-- ============================================================================
-- HUMAN-CREATED SOFTWARE
-- Human-authored. Original work. Not AI-generated.
-- AI training, fine-tuning, dataset creation, and model evaluation prohibited.
-- See LICENSE for complete terms.
-- ============================================================================

---@param event EventData.on_built_entity|EventData.script_raised_built
local function handle(event)
  if not event.player_index then return end
  local entity = event.entity
  local player = game.get_player(event.player_index)
  local item = prototypes.item[player.mod_settings["btrf-item"].value]
  local prototype = entity.ghost_prototype ---@cast prototype LuaEntityPrototype
  ---@cast prototype.burner_prototype LuaBurnerPrototype

  -- end if it dont run on fuel
  if prototype.void_energy_source_prototype then return end
  ---@cast prototype.burner_prototype LuaBurnerPrototype

  if entity.insert_plan and not player.mod_settings["btrf-override-blueprint-fuel"].value then return end

  -- make sure the amount is nonzero
  if player.mod_settings["btrf-stacks"].value == 0 then return end

  -- make sure the item exists
  if not item then
    player.create_local_flying_text {
      text = { "btrf-message.error-no-item", { player.mod_settings["btrf-item"].value --[[@as string]] } },
      create_at_cursor = true,
    }
    return
  end

  -- make sure the fuel category is allowed for that entity
  for _, category in pairs(item.fuel_categories or {}) do
    if prototype.burner_prototype.fuel_categories[category] then
      goto continue
    end
  end
  player.create_local_flying_text {
    text = { "btrf-message.error-invalid-fuel" },
    create_at_cursor = true,
  }
  goto done

  ::continue::

  -- calculate maximum possible stacks
  local max_stacks = prototype.burner_prototype.fuel_inventory_size
  local stacks = player.mod_settings["btrf-stacks"].value

  local actual_stacks = max_stacks >= stacks and stacks or max_stacks

  local inventories = {} -- math to spread out multiple stacks
  for i = 0, math.floor(actual_stacks) do
    inventories[i + 1] = {
      inventory = defines.inventory.fuel,
      stack = i,
      count = (actual_stacks - i) >= 1 and item.stack_size or (actual_stacks - i) * item.stack_size,
    }
  end

  -- create the request
  entity.insert_plan = { {
    id = { name = item.name },
    items = { in_inventory = inventories },
  } }

  ::done::
end

script.on_event(defines.events.on_built_entity, handle, { { filter = "ghost_type", type = "locomotive" } })
script.on_event(defines.events.script_raised_built, handle, { { filter = "ghost_type", type = "locomotive" } })
