Hooks:OverrideFunction(WeaponFactoryTweakData, "create_bonuses", function() end)

Hooks:PostHook(WeaponFactoryTweakData, "init", "CrimDusk_InitModTweakData", function(self)
  for _, data in pairs(self.parts) do data.is_a_unlockable = true end -- All weapon mods are infinite

  -- Apply weapon part stat changes
  for Part, StatTable in pairs(Global.CrimDusk.weapon_parts.stats) do
    self.parts[Part].stats = self.parts[Part].stats or {}
    local OriginalZoom = self.parts[Part].stats.zoom
    local GadgetZoom = self.parts[Part].stats.gadget_zoom
    self.parts[Part].stats = StatTable
    self.parts[Part].stats.spread_moving = StatTable.spread
    if not StatTable.zoom then self.parts[Part].stats.zoom = OriginalZoom end
    if not StatTable.gadget_zoom then self.parts[Part].stats.gadget_zoom = GadgetZoom end

    if StatTable.desc then
      self.parts[Part].has_description = true
      self.parts[Part].desc_id = self.parts[Part].name_id .. "_desc"
    end
  end

  for Part, StatTable in pairs(Global.CrimDusk.weapon_parts.custom_stats) do self.parts[Part].custom_stats = StatTable end
  for Part, PerkTable in pairs(Global.CrimDusk.weapon_parts.perks) do self.parts[Part].perks = PerkTable end

  -- AK74 DMR kit
  self.wpn_fps_ass_74.override.wpn_fps_upg_ass_ak_b_zastava.stats.damage = 50
  self.wpn_fps_ass_74.override.wpn_fps_upg_ass_ak_b_zastava.custom_stats = { fire_rate_multiplier = 0.8, ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5 }

  -- M16 DMR kit
  self.wpn_fps_ass_m16.override.wpn_fps_upg_ass_m4_b_beowulf.stats.damage = 51
  self.wpn_fps_ass_m16.override.wpn_fps_upg_ass_m4_b_beowulf.custom_stats = { fire_rate_multiplier = 0.667, ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5 }

  -- Sting grenades
  local HighDamage = -133
  local LowDamage = -126
  local StingDamage = {
    wpn_fps_gre_m79 = HighDamage, wpn_fps_gre_slap = HighDamage, wpn_fps_ass_contraband = HighDamage, wpn_fps_ass_groza = HighDamage,
    wpn_fps_gre_m32 = LowDamage, wpn_fps_gre_china = LowDamage, wpn_fps_gre_arbiter = LowDamage, wpn_fps_gre_ms3gl = LowDamage
  }

  self.parts.wpn_fps_upg_a_grenade_launcher_hornet.custom_stats.rays = 18
  for weapon, damage in pairs(StingDamage) do
    if self[weapon].override.wpn_fps_upg_a_grenade_launcher_hornet then
      self[weapon].override.wpn_fps_upg_a_grenade_launcher_hornet.stats.damage = damage

    elseif self[weapon].override.wpn_fps_upg_a_underbarrel_hornet then
      self[weapon].override.wpn_fps_upg_a_underbarrel_hornet.custom_stats.damage = damage
    end
  end

  -- Shotgun ammo types
  self.parts.wpn_fps_upg_a_custom_free.custom_stats.rays = 6 -- 000 Buckshot

  -- Slugs
  self.parts.wpn_fps_upg_a_slug.stats.damage = 80
  self.parts.wpn_fps_upg_a_slug.stats.spread = 8
  self.parts.wpn_fps_upg_a_slug.stats.spread_moving = self.parts.wpn_fps_upg_a_slug.stats.spread * 0.5

  -- HE
  self.parts.wpn_fps_upg_a_explosive.stats.damage = 50

  -- Dragon's Breath
  self.parts.wpn_fps_upg_a_dragons_breath.stats.damage = -15
  self.parts.wpn_fps_upg_a_dragons_breath.stats.spread = -3

  -- Tombstone
  self.parts.wpn_fps_upg_a_rip.custom_stats.rays = 1
  self.parts.wpn_fps_upg_a_rip.stats.damage = 30
  self.parts.wpn_fps_upg_a_rip.stats.spread = 6
  self.parts.wpn_fps_upg_a_rip.stats.spread_moving = self.parts.wpn_fps_upg_a_rip.stats.spread * 0.5

  -- Flechette
  self.parts.wpn_fps_upg_a_piercing.custom_stats.rays = 12
  self.parts.wpn_fps_upg_a_piercing.stats.damage = -5
  self.parts.wpn_fps_upg_a_piercing.stats.spread = 4
  self.parts.wpn_fps_upg_a_piercing.stats.spread_moving = self.parts.wpn_fps_upg_a_piercing.stats.spread * 0.5

  -- Remove DLC buckshot
  do local shotguns = { "wpn_fps_shot_saiga", "wpn_fps_shot_r870", "wpn_fps_shot_huntsman", "wpn_fps_shot_serbu", "wpn_fps_sho_ben", "wpn_fps_sho_striker",
      "wpn_fps_sho_ksg", "wpn_fps_pis_judge", "wpn_fps_sho_spas12", "wpn_fps_shot_b682", "wpn_fps_sho_aa12", "wpn_fps_sho_boot", "wpn_fps_shot_m37",
      "wpn_fps_shot_m1897", "wpn_fps_sho_m590", "wpn_fps_sho_rota", "wpn_fps_sho_basset", "wpn_fps_sho_x_basset", "wpn_fps_pis_x_judge", "wpn_fps_sho_x_rota",
      "wpn_fps_sho_coach", "wpn_fps_sho_ultima", "wpn_fps_sho_sko12", "wpn_fps_sho_x_sko12", "wpn_fps_sho_supernova", "wpn_fps_sho_bleckert" }
    for _, weapon in ipairs(shotguns) do
      for index, ammo in ipairs(self[weapon].uses_parts) do
        if ammo == "wpn_fps_upg_a_custom" then table.remove(self[weapon].uses_parts, index) break end
      end
    end
  end

  -- Nuke akimbo mag overrides
  do local akimbos = { "wpn_fps_jowi", "wpn_fps_x_1911", "wpn_fps_x_b92fs", "wpn_fps_x_deagle", "wpn_fps_pis_x_g17", "wpn_fps_pis_x_g22c", "wpn_fps_pis_x_p226",
      "wpn_fps_pis_x_ppk", "wpn_fps_pis_x_usp", "wpn_fps_x_packrat", "wpn_fps_pis_x_rage", "wpn_fps_pis_x_pl14", "wpn_fps_pis_x_sparrow", "wpn_fps_pis_x_legacy",
      "wpn_fps_pis_x_c96", "wpn_fps_pis_x_m1911", "wpn_fps_pis_x_type54", "wpn_fps_pis_x_maxim9", "wpn_fps_pis_x_breech", "wpn_fps_pis_x_chinchilla", "wpn_fps_pis_x_breech",
      "wpn_fps_pis_x_shrew", "wpn_fps_pis_x_hs2000", "wpn_fps_pis_x_g18c", "wpn_fps_pis_x_beer", "wpn_fps_pis_x_czech", "wpn_fps_pis_x_stech", "wpn_fps_pis_x_holt",
      "wpn_fps_pis_x_pmm", "wpn_fps_pis_x_korth", "wpn_fps_pis_x_2006m", "wpn_fps_smg_x_akmsu", "wpn_fps_smg_x_m45", "wpn_fps_smg_x_mp5", "wpn_fps_smg_x_mp7",
      "wpn_fps_smg_x_sr2", "wpn_fps_smg_x_mac10", "wpn_fps_smg_x_cobray", "wpn_fps_smg_x_m1928", "wpn_fps_smg_x_pm9", "wpn_fps_smg_x_scorpion", "wpn_fps_smg_x_baka",
      "wpn_fps_smg_x_mp9", "wpn_fps_smg_x_olympic", "wpn_fps_smg_x_schakal", "wpn_fps_smg_x_shepheard", "wpn_fps_smg_x_vityaz", "wpn_fps_smg_x_erma", "wpn_fps_smg_x_tec9",
      "wpn_fps_smg_x_p90", "wpn_fps_smg_x_polymer", "wpn_fps_smg_x_coal", "wpn_fps_smg_x_sterling", "wpn_fps_smg_x_uzi", "wpn_fps_sho_x_rota", "wpn_fps_sho_x_sko12",
      "wpn_fps_sho_x_basset", "wpn_fps_pis_x_judge" }
    for _, weapon in ipairs(akimbos) do
      if self[weapon].override then
        for _, mod in pairs(self[weapon].override) do
          if mod.stats and mod.stats.extra_ammo then mod.stats = nil end
        end
      end
    end
  end

  -- Bayonet buff
  self.parts.wpn_fps_snp_mosin_ns_bayonet.stats = {
    concealment = -2, weapon_type = "sharp",
    min_damage = 5, max_damage = 5,
    min_damage_effect = 0.5, max_damage_effect = 0.5,
    value = 1
  }

  -- Exclusive set ammo types
  self.parts.wpn_fps_conversion_ammo_elec = {
    a_obj = "a_body", type = "ammo", sub_type = "ammo_electric", stats = { value = 1 },
    unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy", third_unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy",
    custom_stats = { bullet_class = "InstantElectricBulletBase", can_shoot_through_enemy = false, can_shoot_through_shield = false, can_shoot_through_wall = false }
  }
  self.parts.wpn_fps_conversion_ammo_expsmall = {
    a_obj = "a_body", type = "ammo", sub_type = "ammo_explosive", stats = { value = 1 },
    unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy", third_unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy",
    custom_stats = { bullet_class = "InstantTinyExplosiveBulletBase", ignore_statistic = true, can_shoot_through_enemy = false, can_shoot_through_shield = false, can_shoot_through_wall = false }
  }
  self.parts.wpn_fps_conversion_ammo_conc = {
    a_obj = "a_body", type = "ammo", sub_type = "ammo_explosive", stats = { value = 1 },
    unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy", third_unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy",
    custom_stats = { bullet_class = "ConcussiveInstantBulletBase", ammo_pickup_min_mul = 0.75, ammo_pickup_max_mul = 0.75 }
  }
  self.parts.wpn_fps_conversion_ammo_poison = {
    a_obj = "a_body", type = "ammo", sub_type = "ammo_poison", stats = { value = 1 },
    unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy", third_unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy",
    custom_stats = { bullet_class = "PoisonBulletBase", dot_data_name = "ammo_rip" }
  }
  self.parts.wpn_fps_conversion_ammo_custom = {
    a_obj = "a_body", type = "ammo", sub_type = "ammo_slug", stats = { value = 1 },
    unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy", third_unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy"
  }

  -- Korth exclusive set
  table.insert(self.parts.wpn_fps_pis_korth_conversionkit.adds, "wpn_fps_conversion_ammo_elec")

  -- WASP exclusive set
  table.insert(self.parts.wpn_fps_smg_fmg9_conversion.adds, "wpn_fps_conversion_ammo_expsmall")

  -- Scout exclusive set
  self.parts.wpn_fps_snp_scout_conversion.forbids = { "wpn_fps_snp_scout_bolt_speed" }

  -- Argos exclusive set
  table.insert(self.parts.wpn_fps_sho_ultima_body_kit.adds, "wpn_fps_conversion_ammo_elec")
  self.parts.wpn_fps_sho_ultima_body_kit.override.wpn_fps_sho_ultima_body_standard.perks = {}
  self.parts.wpn_fps_sho_ultima_body_kit.override.wpn_fps_conversion_ammo_elec = {
    custom_stats = { bullet_class = "InstantElectricBulletBase", ammo_pickup_min_mul = 0.75, ammo_pickup_max_mul = 0.75 }
  }

  -- VD12 exclusive set
  self.parts.wpn_fps_sho_sko12_conversion.adds = { "wpn_fps_conversion_ammo_conc" }

  -- Rodion exclusive set
  self.parts.wpn_fps_ass_tkb_conversion.adds = { "wpn_fps_conversion_ammo_poison" }

  -- G2 exclusive set
  self.parts.wpn_fps_snp_contender_conversion.adds = { "wpn_fps_conversion_ammo_expsmall" }
  self.parts.wpn_fps_snp_contender_conversion.override.wpn_fps_conversion_ammo_expsmall = {
    custom_stats = { bullet_class = "InstantExplosiveBulletBase", ignore_statistic = true, can_shoot_through_enemy = false, can_shoot_through_shield = false, can_shoot_through_wall = false }
  }

  -- Stoner exclusive set
  self.parts.wpn_fps_lmg_kacchainsaw_conversionkit.adds = { "wpn_fps_conversion_ammo_elec" }

  -- HCAR exclusive set
  table.insert(self.parts.wpn_fps_lmg_hcar_body_conversionkit.adds, "wpn_fps_conversion_ammo_expsmall")

  -- AWP Dragon Lore
  table.insert(self.parts.wpn_fps_snp_awp_conversion_dragonlore.adds, "wpn_fps_conversion_ammo_custom")
  self.parts.wpn_fps_snp_awp_conversion_dragonlore.override.wpn_fps_conversion_ammo_custom = {
    custom_stats = { can_shoot_through_wall = true }
  }

  -- AWP Badlands
  self.parts.wpn_fps_snp_awp_conversion_wildlands.adds = { "wpn_fps_conversion_ammo_expsmall" }
  self.parts.wpn_fps_snp_awp_conversion_wildlands.override.wpn_fps_conversion_ammo_expsmall = {
    custom_stats = { bullet_class = "InstantExplosiveBulletBase", ignore_statistic = true, can_shoot_through_enemy = false, can_shoot_through_shield = false, can_shoot_through_wall = false }
  }

  -- Hailstorm set
  table.insert(self.parts.wpn_fps_hailstorm_conversion.adds, "wpn_fps_conversion_ammo_custom")
  self.parts.wpn_fps_hailstorm_conversion.override.wpn_fps_conversion_ammo_custom = {
    custom_stats = { can_shoot_through_enemy = true, armor_piercing_add = 1, can_shoot_through_shield = true, can_shoot_through_wall = true }
  }

  -- Deimos set
  table.insert(self.parts.wpn_fps_sho_supernova_conversion.adds, "wpn_fps_conversion_ammo_custom")
  self.parts.wpn_fps_sho_supernova_conversion.override.wpn_fps_conversion_ammo_custom = {
    custom_stats = { can_shoot_through_enemy = true }
  }

  -- M4 exclusive set (TODO; get this working)
  self.parts.wpn_fps_m4_upg_fg_mk12_bipod_dummy = {
    a_obj = "a_body", type = "bipod", sub_type = "bipod", stats = { value = 1 },
    animations = { deploy = "deploy", undeploy = "undeploy" }, perks = { "bipod" },
    unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy"
  }
  table.insert(self.parts.wpn_fps_m4_upg_fg_mk12.adds, "wpn_fps_conversion_ammo_custom")
  --table.insert(self.parts.wpn_fps_m4_upg_fg_mk12.adds, "wpn_fps_m4_upg_fg_mk12_bipod_dummy")
  self.parts.wpn_fps_m4_upg_fg_mk12.override.wpn_fps_conversion_ammo_custom = {
    custom_stats = { can_shoot_through_enemy = true }
  }

  -- Deagle exclusive set
  table.insert(self.parts.wpn_fps_pis_deagle_ck.adds, "wpn_fps_conversion_ammo_custom")
  self.parts.wpn_fps_pis_deagle_ck.override.wpn_fps_conversion_ammo_custom = {
    custom_stats = { can_shoot_through_enemy = true }
  }

  -- Block custom ammo for shotgun sets
  do local ShotgunAmmo = { "wpn_fps_upg_a_custom_free", "wpn_fps_upg_a_rip", "wpn_fps_upg_a_explosive", "wpn_fps_upg_a_piercing", "wpn_fps_upg_a_slug", "wpn_fps_upg_a_dragons_breath" }
    for _, ammo in ipairs(ShotgunAmmo) do
      table.insert(self.parts.wpn_fps_sho_ultima_body_kit.forbids, ammo) -- forced electric
      table.insert(self.parts.wpn_fps_sho_sko12_conversion.forbids, ammo) -- forced concussion
    end
  end

  -- Match Strike Magazine
  self.parts.wpn_fps_strike_incen_ammo = {
    a_obj = "a_body", type = "ammo", sub_type = "ammo_dragons_breath", stats = { value = 1 }, hit_effect = "dragonsbreath",
    unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy", third_unit = "units/payday2/weapons/wpn_upg_dummy/wpn_upg_dummy",
    custom_stats = { bullet_class = "FlameBulletBase", dot_data_name = "ammo_dragons_breath", ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5, can_shoot_through_shield = false }
  }
  self.parts.wpn_fps_m4_uupg_m_strike.adds = { "wpn_fps_strike_incen_ammo" }

  -- Default weapon changes
  for i, mod in ipairs(self.wpn_fps_pis_beer.uses_parts) do
    if mod == "wpn_fps_upg_i_burstfire" then table.remove(self.wpn_fps_pis_beer.uses_parts, i) break end
  end
  for i, mod in ipairs(self.wpn_fps_pis_x_beer.uses_parts) do
    if mod == "wpn_fps_upg_i_burstfire" then table.remove(self.wpn_fps_pis_x_beer.uses_parts, i) break end
  end

  for i, mod in ipairs(self.wpn_fps_ass_famas.uses_parts) do
    if mod == "wpn_fps_upg_i_burstfire" then table.remove(self.wpn_fps_ass_famas.uses_parts, i) break end
  end

  --[[
  for index, mod in ipairs(self.wpn_fps_ass_contraband.default_blueprint) do
    if mod == "wpn_fps_ass_contraband_gl_m203" then table.remove(self.wpn_fps_ass_contraband.default_blueprint, index) break end
  end
  ]]
end)