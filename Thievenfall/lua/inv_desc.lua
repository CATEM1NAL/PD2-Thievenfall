Hooks:PostHook(WeaponDescription, "_get_base_stats", "CrimDusk_GetWeaponBaseStats", function(name)
  local BaseStats = Hooks:GetReturn()
  if BaseStats.totalammo then
    BaseStats.totalammo.index = 0
    BaseStats.totalammo.value = tweak_data.weapon[name].NR_CLIPS_MAX
  end
  return BaseStats
end)

Hooks:OverrideFunction(WeaponDescription, "_get_mods_stats", function(name, base_stats, equipped_mods, bonus_stats)
  local mods_stats = {}
  local weapon_tweak = tweak_data.weapon[name]
  local modifier_stats = weapon_tweak.stats_modifiers

  for _, stat in pairs(WeaponDescription._stats_shown) do
    mods_stats[stat.name] = {}
    mods_stats[stat.name].index = 0
    mods_stats[stat.name].value = 0
  end

  if equipped_mods then
    local tweak_stats = tweak_data.weapon.stats
    local tweak_factory = tweak_data.weapon.factory.parts
    local factory_id = managers.weapon_factory:get_factory_id_by_weapon_id(name)
    local default_blueprint = managers.weapon_factory:get_default_blueprint_by_factory_id(factory_id)

    if bonus_stats then
      for _, stat in pairs(WeaponDescription._stats_shown) do
        if stat.name == "magazine" then
          local ammo = mods_stats[stat.name].index

          ammo = ammo and ammo + (tweak_data.weapon[name].stats.extra_ammo or 0)
          mods_stats[stat.name].value = mods_stats[stat.name].value + (ammo and tweak_data.weapon.stats.extra_ammo[ammo] or 0)

        elseif stat.name == "totalammo" then
          local ammo = bonus_stats.extra_mags
          mods_stats[stat.name].value = mods_stats[stat.name].value + (ammo or 0)

        else
          mods_stats[stat.name].index = mods_stats[stat.name].index + (bonus_stats[stat.name] or 0)
        end
      end
    end

    local part_data

    for _, mod in ipairs(equipped_mods) do
      part_data = managers.weapon_factory:get_part_data_by_part_id_from_weapon(mod, factory_id, default_blueprint)

      if part_data then
        for _, stat in pairs(WeaponDescription._stats_shown) do
          if part_data.stats then
            if stat.name == "magazine" then
              local ammo = part_data.stats.extra_ammo
              ammo = ammo and ammo + (tweak_data.weapon[name].stats.extra_ammo or 0)
              mods_stats[stat.name].value = mods_stats[stat.name].value + (ammo and tweak_data.weapon.stats.extra_ammo[ammo] or 0)
              if part_data.custom_stats and part_data.custom_stats.ammo_offset then mods_stats[stat.name].value = mods_stats[stat.name].value + part_data.custom_stats.ammo_offset end

            elseif stat.name == "totalammo" then
              local ammo = part_data.stats.extra_mags
              mods_stats[stat.name].value = mods_stats[stat.name].value + (ammo or 0)

            elseif stat.name == "reload" then
              mods_stats[stat.name].index = mods_stats[stat.name].index + (part_data.stats[stat.name] or 0)

            elseif stat.name == "fire_rate" then
              if part_data.custom_stats and part_data.custom_stats.fire_rate_multiplier then
                mods_stats[stat.name].value = mods_stats[stat.name].value + (part_data.custom_stats.fire_rate_multiplier - 1)
              end

            elseif stat.name == "damage" and part_data.custom_stats and part_data.custom_stats.launcher_grenade then
              local projectile_type = weapon_tweak.projectile_types and weapon_tweak.projectile_types[part_data.custom_stats.launcher_grenade] or part_data.custom_stats.launcher_grenade
              mods_stats[stat.name].projectile_type = projectile_type

            else
              mods_stats[stat.name].index = mods_stats[stat.name].index + (part_data.stats[stat.name] or 0)
            end
          end
        end
      end
    end

    local index, stat_name

    for _, stat in pairs(WeaponDescription._stats_shown) do
      stat_name = stat.name

      if mods_stats[stat.name].index and tweak_stats[stat_name] then
        if stat_name == "reload" then
          local chosen_index = math.clamp(base_stats[stat_name].index + mods_stats[stat_name].index, 1, #tweak_stats[stat_name])
          local reload_time = managers.blackmarket:get_reload_time(name)
          local mult = 1 / tweak_stats[stat_name][chosen_index]
          local mod_value = reload_time * mult

          mods_stats[stat.name].value = mod_value - base_stats[stat.name].value

        elseif stat.name == "damage" and mods_stats[stat.name].projectile_type then
          local mod = modifier_stats and modifier_stats[stat.name] or 1
          local projectile_tweak = tweak_data.projectiles[mods_stats[stat.name].projectile_type]
          mods_stats[stat.name].value = projectile_tweak.damage * mod - base_stats[stat.name].value

        else
          if stat_name == "concealment" then index = base_stats[stat.name].index + mods_stats[stat.name].index
          else index = math.clamp(base_stats[stat.name].index + mods_stats[stat.name].index, 1, #tweak_stats[stat_name]) end

          mods_stats[stat.name].value = stat.index and index or tweak_stats[stat_name][index] * tweak_data.gui.stats_present_multiplier
          local offset = math.min(tweak_stats[stat_name][1], tweak_stats[stat_name][#tweak_stats[stat_name]]) * tweak_data.gui.stats_present_multiplier
          if stat.offset then mods_stats[stat.name].value = mods_stats[stat.name].value - offset end

          if stat.revert then
            local max_stat = math.max(tweak_stats[stat_name][1], tweak_stats[stat_name][#tweak_stats[stat_name]]) * tweak_data.gui.stats_present_multiplier
            if stat.offset then max_stat = max_stat - offset end
            mods_stats[stat.name].value = max_stat - mods_stats[stat.name].value
          end

          if modifier_stats and modifier_stats[stat.name] then
            local mod = modifier_stats[stat.name]

            if stat.revert and not stat.index then
              local real_base_value = tweak_stats[stat_name][index]
              local modded_value = real_base_value * mod
              local offset = math.min(tweak_stats[stat_name][1], tweak_stats[stat_name][#tweak_stats[stat_name]])

              if stat.offset then modded_value = modded_value - offset end
              local max_stat = math.max(tweak_stats[stat_name][1], tweak_stats[stat_name][#tweak_stats[stat_name]])
              if stat.offset then max_stat = max_stat - offset end
              local new_value = (max_stat - modded_value) * tweak_data.gui.stats_present_multiplier

              if mod ~= 0 and (modded_value > tweak_stats[stat_name][1] or modded_value < tweak_stats[stat_name][#tweak_stats[stat_name]]) then
                new_value = (new_value + mods_stats[stat.name].value / mod) / 2
              end

              mods_stats[stat.name].value = new_value

            else
              mods_stats[stat.name].value = mods_stats[stat.name].value * mod
            end
          end

          if stat.percent then
            local max_stat = stat.index and #tweak_stats[stat.name] or math.max(tweak_stats[stat.name][1], tweak_stats[stat.name][#tweak_stats[stat.name]]) * tweak_data.gui.stats_present_multiplier
            if stat.offset then max_stat = max_stat - offset end

            local ratio = mods_stats[stat.name].value / max_stat
            mods_stats[stat.name].value = ratio * 100
          end

          mods_stats[stat.name].value = mods_stats[stat.name].value - base_stats[stat.name].value
        end
      elseif stat.name == "fire_rate" then mods_stats[stat.name].value = base_stats[stat.name].value * mods_stats[stat.name].value end
    end
  end

  return mods_stats
end)

Hooks:OverrideFunction(WeaponDescription, "_get_skill_stats", function(name, category, slot, base_stats, mods_stats, silencer, single_mod, auto_mod, blueprint)
  local skill_stats = {}
  local tweak_stats = tweak_data.weapon.stats

  for _, stat in pairs(WeaponDescription._stats_shown) do
    skill_stats[stat.name] = {}
    skill_stats[stat.name].value = 0
  end

  local detection_risk = 0

  if category then
    local custom_data = {}
    custom_data[category] = managers.blackmarket:get_crafted_category_slot(category, slot)
    detection_risk = managers.blackmarket:get_suspicion_offset_from_custom_data(custom_data, tweak_data.player.SUSPICION_OFFSET_LERP or 0.75)
    detection_risk = detection_risk * 100
  end

  local base_value, base_index, modifier, multiplier
  local factory_id = managers.weapon_factory:get_factory_id_by_weapon_id(name)
  local weapon_tweak = tweak_data.weapon[name]
  local primary_category = weapon_tweak.categories[1]

  for _, stat in ipairs(WeaponDescription._stats_shown) do
    if weapon_tweak.stats[stat.stat_name or stat.name] or stat.name == "totalammo" or stat.name == "fire_rate" then
      if stat.name == "magazine" then
        skill_stats[stat.name].value = math.floor((base_stats.magazine.value + mods_stats.magazine.value) * (managers.player:upgrade_value("weapon", "clip_ammo_increase", 0)))
        if primary_category == "akimbo" then skill_stats[stat.name].value = skill_stats[stat.name].value * 2 end

        skill_stats[stat.name].skill_in_effect = managers.player:has_category_upgrade("weapon", "clip_ammo_increase")

      elseif stat.name == "totalammo" then
        skill_stats.totalammo.value = managers.player:upgrade_value("weapon", "extra_magazines", 0)
        skill_stats.totalammo.skill_in_effect = skill_stats.totalammo.value > 0 and true or false

      elseif stat.name == "reload" then
        local mult = 1 + (1 - managers.player:upgrade_value("weapon", "passive_reload_speed_multiplier", 1))
        skill_stats[stat.name].skill_in_effect = managers.player:has_category_upgrade("weapon", "passive_reload_speed_multiplier")

        mult = 1 / managers.blackmarket:_convert_add_to_mul(mult)

        local diff = base_stats[stat.name].value * mult - base_stats[stat.name].value
        skill_stats[stat.name].value = skill_stats[stat.name].value + diff

      else
        base_value = math.max(base_stats[stat.name].value + mods_stats[stat.name].value, 0)

        if base_stats[stat.name].index and mods_stats[stat.name].index then
          base_index = base_stats[stat.name].index + mods_stats[stat.name].index
        end

        multiplier = 1
        modifier = 0

        local is_single_shot = managers.weapon_factory:has_perk("fire_mode_single", factory_id, blueprint)

        if stat.name == "damage" then
          multiplier = managers.blackmarket:damage_multiplier(name, weapon_tweak.categories, silencer, detection_risk, nil, blueprint)
          modifier = math.floor(managers.blackmarket:damage_addend(name, weapon_tweak.categories, silencer, detection_risk, nil, blueprint) * tweak_data.gui.stats_present_multiplier * multiplier)

        elseif stat.name == "spread" then
          local fire_mode = single_mod and "single" or auto_mod and "auto" or weapon_tweak.FIRE_MODE or "single"
          multiplier = managers.blackmarket:accuracy_multiplier(name, weapon_tweak.categories, silencer, nil, nil, fire_mode, blueprint, nil, is_single_shot)
          modifier = managers.blackmarket:accuracy_addend(name, weapon_tweak.categories, base_index, silencer, nil, fire_mode, blueprint, nil, is_single_shot) * tweak_data.gui.stats_present_multiplier

        elseif stat.name == "recoil" then
          multiplier = managers.blackmarket:recoil_multiplier(name, weapon_tweak.categories, silencer, blueprint)
          modifier = managers.blackmarket:recoil_addend(name, weapon_tweak.categories, base_index, silencer, blueprint, nil, is_single_shot) * tweak_data.gui.stats_present_multiplier

        elseif stat.name == "suppression" then
          multiplier = managers.blackmarket:threat_multiplier(name, weapon_tweak.categories, silencer)

        elseif stat.name == "concealment" then
          if silencer and managers.player:has_category_upgrade("player", "silencer_concealment_increase") then
            modifier = managers.player:upgrade_value("player", "silencer_concealment_increase", 0)
          end

          if silencer and managers.player:has_category_upgrade("player", "silencer_concealment_penalty_decrease") then
            local stats = managers.weapon_factory:get_perk_stats("silencer", factory_id, blueprint)

            if stats and stats.concealment then
              modifier = modifier + math.min(managers.player:upgrade_value("player", "silencer_concealment_penalty_decrease", 0), math.abs(stats.concealment))
            end
          end

        elseif stat.name == "fire_rate" then
          base_value = math.max(base_stats[stat.name].value, 0)
          if base_stats[stat.name].index then
            base_index = base_stats[stat.name].index
          end

          multiplier = managers.blackmarket:fire_rate_multiplier(name, weapon_tweak.categories, silencer, detection_risk, nil, blueprint)
        end

        if modifier ~= 0 then
          local offset = math.min(tweak_stats[stat.name][1], tweak_stats[stat.name][#tweak_stats[stat.name]]) * tweak_data.gui.stats_present_multiplier

          if stat.revert then modifier = -modifier end

          if stat.percent then
            local max_stat = stat.index and #tweak_stats[stat.name] or math.max(tweak_stats[stat.name][1], tweak_stats[stat.name][#tweak_stats[stat.name]]) * tweak_data.gui.stats_present_multiplier
            if stat.offset then max_stat = max_stat - offset end
            local ratio = modifier / max_stat
            modifier = ratio * 100
          end
        end

        if stat.revert then multiplier = 1 / math.max(multiplier, 0.01) end

        skill_stats[stat.name].skill_in_effect = multiplier ~= 1 or modifier ~= 0
        skill_stats[stat.name].value = modifier + base_value * multiplier - base_value
      end
    end
  end

  return skill_stats
end)

Hooks:OverrideFunction(WeaponDescription, "_get_stats", function(name, category, slot, blueprint)
  local equipped_mods
  local silencer = false
  local single_mod = false
  local auto_mod = false
  local factory_id = managers.weapon_factory:get_factory_id_by_weapon_id(name)
  local blueprint = blueprint or slot and managers.blackmarket:get_weapon_blueprint(category, slot) or managers.weapon_factory:get_default_blueprint_by_factory_id(factory_id)

  if blueprint then
    equipped_mods = deep_clone(blueprint)

    local factory_id = managers.weapon_factory:get_factory_id_by_weapon_id(name)
    local default_blueprint = managers.weapon_factory:get_default_blueprint_by_factory_id(factory_id)

    if equipped_mods then
      silencer = managers.weapon_factory:has_perk("silencer", factory_id, equipped_mods)
      single_mod = managers.weapon_factory:has_perk("fire_mode_single", factory_id, equipped_mods)
      auto_mod = managers.weapon_factory:has_perk("fire_mode_auto", factory_id, equipped_mods) or managers.weapon_factory:has_perk("fire_mode_burst", factory_id, equipped_mods)
    end
  end

  local base_stats = WeaponDescription._get_base_stats(name)
  local mods_stats = WeaponDescription._get_mods_stats(name, base_stats, equipped_mods)
  local skill_stats = WeaponDescription._get_skill_stats(name, category, slot, base_stats, mods_stats, silencer, single_mod, auto_mod, blueprint)

  return base_stats, mods_stats, skill_stats
end)