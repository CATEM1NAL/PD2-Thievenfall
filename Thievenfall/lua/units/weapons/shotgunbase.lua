local mvec_to = Vector3()
local mvec_right = Vector3()
local mvec_up = Vector3()
local mvec_ax = Vector3()
local mvec_ay = Vector3()
local mvec_spread_direction = Vector3()

Hooks:OverrideFunction(ShotgunBase, "_fire_raycast", function(self, user_unit, from_pos, direction, dmg_mul, shoot_player, spread_mul, autohit_mul, suppr_mul)
  if self:gadget_overrides_weapon_functions() then
    return self:gadget_function_override("_fire_raycast", self, user_unit, from_pos, direction, dmg_mul, shoot_player, spread_mul, autohit_mul, suppr_mul)
  end

  local result = {}
  local all_hits = {}
  local hit_effects = {}
  local all_enemies_hit = {}
  local alert_rays = self._alert_events and {}

  do
    local alert_rays_lookup = alert_rays and {}

    -- THIS IS THE CHANGED PART --

    local function on_hit(ray_hits)
      for _, hit in ipairs(ray_hits) do
        local unit_key = hit.unit:key()
        local char_dmg_ext = hit.unit:character_damage()

        if not char_dmg_ext then
          local base_ext = hit.unit:base()

          if not hit.unit:in_slot(self.shield_mask) or not base_ext then
            all_hits[#all_hits + 1] = hit
            if alert_rays then alert_rays[#alert_rays + 1] = hit end

          if alert_rays then
            alert_rays_lookup[unit_key] = #alert_rays + 1
            alert_rays[#alert_rays + 1] = hit
          end

          if alert_rays then alert_rays[alert_rays_lookup[unit_key]] = hit end
          else hit_effects[#hit_effects + 1] = hit end
        end

        all_hits[#all_hits + 1] = hit

        if alert_rays then
          alert_rays_lookup[unit_key] = #alert_rays + 1
          alert_rays[#alert_rays + 1] = hit
        end

        if alert_rays then alert_rays[alert_rays_lookup[unit_key]] = hit end
      end
    end

    -- CHANGED PART ENDS HERE --

    local ray_distance = self:weapon_range(user_unit)
    local can_autoaim = self._autoaim and self._autohit_data and true or false
    local spread_x, spread_y = self:_get_spread(user_unit)

    spread_y = spread_y or spread_x
    spread_mul = spread_mul or 1

    mvector3.cross(mvec_right, direction, math.UP)
    mvector3.normalize(mvec_right)
    mvector3.cross(mvec_up, direction, mvec_right)
    mvector3.normalize(mvec_up)

    for i = 1, self._rays do
      mvector3.set(mvec_ax, mvec_right)
      mvector3.set(mvec_ay, mvec_up)
      mvector3.set(mvec_spread_direction, direction)

      local theta = math.random() * 360

      mvector3.multiply(mvec_ax, math.rad(math.sin(theta) * (math.random() * spread_x) * spread_mul))
      mvector3.multiply(mvec_ay, math.rad(math.cos(theta) * (math.random() * spread_y) * spread_mul))
      mvector3.add(mvec_spread_direction, mvec_ax)
      mvector3.add(mvec_spread_direction, mvec_ay)
      mvector3.set(mvec_to, mvec_spread_direction)
      mvector3.multiply(mvec_to, ray_distance)
      mvector3.add(mvec_to, from_pos)

      local ray_hits, hit_enemy, enemies_hit = self:_collect_hits(from_pos, mvec_to)

      if can_autoaim then
        can_autoaim = false
        local weight = 0.1
        if hit_enemy then self._autohit_current = (self._autohit_current + weight) / (1 + weight)

        else
          local auto_hit_candidate, enemies_to_suppress = self:check_autoaim(from_pos, direction, nil, nil, nil, true)

          result.enemies_in_cone = enemies_to_suppress or false

          if auto_hit_candidate then
            local autohit_chance = self:get_current_autohit_chance_for_roll()
            if autohit_mul then autohit_chance = autohit_chance * autohit_mul end

            if autohit_chance > math.random() then
              self._autohit_current = (self._autohit_current + weight) / (1 + weight)

              mvector3.set(mvec_spread_direction, auto_hit_candidate.ray)
              mvector3.set(mvec_to, mvec_spread_direction)
              mvector3.multiply(mvec_to, ray_distance)
              mvector3.add(mvec_to, from_pos)

              ray_hits, hit_enemy, enemies_hit = self:_collect_hits(from_pos, mvec_to)
            end
          end

          if hit_enemy then self._autohit_current = (self._autohit_current + weight) / (1 + weight)
          elseif auto_hit_candidate then self._autohit_current = self._autohit_current / (1 + weight) end
        end
      end

      if hit_enemy then
        for u_key, enemy in pairs(enemies_hit) do
          all_enemies_hit[u_key] = enemy
        end
      end

      if ray_hits and next(ray_hits) then
        on_hit(ray_hits)
        result.hit_enemy = result.hit_enemy or ray_hits[#ray_hits].unit:character_damage() and true or false
      end
    end
  end

  do
    local function sort_f(a, b) return a.distance < b.distance end

    table.sort(all_hits, sort_f)
    table.sort(hit_effects, sort_f)
    if alert_rays then table.sort(alert_rays, sort_f) end
  end

  local hit_count = 0
  local hit_anyone = false
  local cop_kill_count = 0
  local kill_data = {}
  kill_data.kills = 0
  kill_data.headshots = 0
  kill_data.civilian_kills = 0

  local bullet_class = self:bullet_class()
  local damage = self:_get_current_damage(dmg_mul)
  local check_additional_achievements = self._ammo_data and self._ammo_data.check_additional_achievements

  for _, hit in ipairs(hit_effects) do bullet_class:on_collision_effects(hit, self._unit, user_unit, damage) end

  do
    local hit_through_wall = false
    local hit_through_shield = false
    local is_civ_f = CopDamage.is_civilian

    for _, hit in ipairs(all_hits) do
      local dmg = self:get_damage_falloff(damage, hit, user_unit)

      if dmg > 0 then
        local hit_result = bullet_class:on_collision(hit, self._unit, user_unit, dmg)

        hit_result = managers.mutators:modify_value("ShotgunBase:_fire_raycast", hit_result)

        if check_additional_achievements then
          hit_through_wall = hit_through_wall or hit.unit:in_slot(self.wall_mask)
          hit_through_shield = hit_through_shield or hit.unit:in_slot(self.shield_mask) and alive(hit.unit:parent())
        end

        if hit_result then
          hit.damage_result = hit_result
          hit_anyone = true
          hit_count = hit_count + 1

          if hit_result.type == "death" then
            kill_data.kills = kill_data.kills + 1

            local unit_base = hit.unit:base()
            local unit_type = unit_base and unit_base._tweak_table
            local is_civilian = unit_type and is_civ_f(unit_type)

            if is_civilian then kill_data.civilian_kills = kill_data.civilian_kills + 1
            else cop_kill_count = cop_kill_count + 1 end

            if check_additional_achievements then
              self:_check_kill_achievements(cop_kill_count, unit_base, unit_type, is_civilian, hit_through_wall, hit_through_shield)
            end
          end
        end
      end
    end
  end

  if check_additional_achievements then
    self:_check_tango_achievements(cop_kill_count)
  end

  self:_check_one_shot_shotgun_achievements(kill_data)

  if result.enemies_in_cone == nil then
    result.enemies_in_cone = self._suppression and self:check_suppression(from_pos, direction, all_enemies_hit) or nil
  elseif all_enemies_hit and self._suppression then
    result.enemies_in_cone = result.enemies_in_cone or {}

    local all_enemies = managers.enemy:all_enemies()

    for u_key, enemy in pairs(all_enemies_hit) do
      if all_enemies[u_key] then result.enemies_in_cone[u_key] = { error_mul = 1, unit = enemy } end
    end
  end

  if alert_rays then result.rays = alert_rays end

  if self._autoaim then
    self._shot_fired_stats_table.hit = hit_anyone
    self._shot_fired_stats_table.hit_count = hit_count

    if not self._ammo_data or not self._ammo_data.ignore_statistic then managers.statistics:shot_fired(self._shot_fired_stats_table) end
  end

  return result
end)

Hooks:OverrideFunction(InstantElectricBulletBase, "give_impact_damage", function(self, col_ray, weapon_unit, user_unit, damage, armor_piercing)
  --Utils.PrintTable(col_ray)
  if col_ray.distance > 1000 then return end
  local hit_unit = col_ray.unit
  local action_data = {}

  action_data.damage = damage or 0
  action_data.weapon_unit = weapon_unit
  action_data.attacker_unit = user_unit
  action_data.col_ray = col_ray
  action_data.armor_piercing = armor_piercing
  action_data.attacker_unit = user_unit
  action_data.attack_dir = col_ray.ray
  action_data.variant = weapon_unit:base() and weapon_unit:base().get_tase_strength and weapon_unit:base():get_tase_strength() or "light"

  local defense_data = hit_unit and hit_unit:character_damage().damage_tase and hit_unit:character_damage():damage_tase(action_data)

  return defense_data
end)