--[[ **PLEASE READ BEFORE DOING ANYTHING**
  This file dictates weapon mod stats. These are handled in a few different places as dictated by vanilla,
  so it's important to get these right and put them in the right places. This file is only loaded on game launch,
  meaning any modifications require a full restart to apply.

  **weapon_parts.custom_stats**: encompasses more complex stat changes:
    **fire_rate_multiplier**: Float. Modifies fire rate.
    **ammo_pickup_[min/max]_mul**: Float. Modifies the minimum/maximum ammo pickup.
    **movement_speed**: Float. Movement speed multiplier.
    **armor_piercing_add**: Float. Chance of shots penetrating body armor. 1.0 = 100%.
    **can_shoot_through_enemy**: Bool. Whether this mod enables bullet pen on characters.
    **can_shoot_through_shield**: Bool. Whether this mod enables bullet pen on shields.
    **can_shoot_through_wall**: Bool. Whether this mod enables bullet pen through walls.
    **rays**: Int. How many shots the weapon fires at once (i.e. shotgun pellets).
    **falloff_mul**: Float. Modifies damage falloff distance(?).

  **weapon_parts.perks**: special features.
    **silencer**: this mod is a silencer.
    **gadget**: this mod is a gadget.
    **scope**: this mod is a sight.
    **second_sight**: this mod is a backup sight.
    **underbarrel**: this mod is an underbarrel.
    **bipod**: this mod is a bipod.

    **fire_mode_single**: lock the weapon to single shot.
    **fire_mode_burst**: lock the weapon to burst-fire.
    **fire_mode_auto**: lock the weapon to automatic.
    **highlight**: automatically mark enemies when aiming at them.

  **weapon_parts.stats**: the main stats as seen on the menu, alongside some others.
    **extra_ammo**: Int, can be negative. Affects mag capacity.
    **extra_mags**: Int, can be negative. Affects reserve mags.
    **damage**: Int, can be negative. Affects damage.
    **spread**: Int, can be negative - value is multiplied by 4 in-game. Affects accuracy.
    **recoil**: Int, can be negative - value is multiplied by 4 in-game. Affects stability.
    **suppression**: Int, can be negative. Value applies weirdly. Affects threat.
    **reload**: Int, can be negative. Value applies weirdly. Affects reload time.

    **alert_size**: Int, can be negative. Value applies weirdly. Affects gunshot alert distance.
    **value**: Int, 1 to 10. Determines cost.

    **desc**: Bool. Determines whether this mod has a description.
]]

local attachments = {
  -- Gadgets
  light = { concealment = -1, recoil = 2, value = 3 },
  stealth_light = { recoil = 1, value = 3 },
  laser = { concealment = -1, spread = 2, value = 5 },
  stealth_laser = { spread = 1, value = 5 },
  laser_light = { concealment = -2, spread = 1, recoil = 1, value = 8 },

  -- Sights
  no_zoom = { concealment = -1, recoil = 1, value = 6 },
  low_zoom = { concealment = -2, recoil = 2, zoom = 4, value = 6 },
  high_zoom = { concealment = -2, spread = 2, zoom = 5, value = 6 },
  piggyback = { concealment = -3, recoil = 1, zoom = 6, spread = 1 },
  scope = { concealment = -1, recoil = 1, spread = 2, value = 9 },
  iron_sight = { spread = 1, value = 4 },
  sniper_iron = { concealment = 2, value = 4 },

  -- Mags
  quadstack = { concealment = -1, extra_ammo = 30, reload = -2, recoil = 1, extra_mags = -2, value = 3 },
  quickpull = { concealment = -1, reload = 4, extra_mags = -1, recoil = -1, value = 2 },
  recoilmag = { recoil = 1, spread = -1, value = 1 },

  -- Barrels
  dmr_kit = { fire_rate_multiplier = 0.65, ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5, movement_speed = 0.95 },
  short_barrel = { fire_rate_multiplier = 1.1, ammo_pickup_min_mul = 1.05, ammo_pickup_max_mul = 1.05, movement_speed = 1.05 },

  -- Barrel ext.
  muzzle_brake = { concealment = -1, alert_size = -1, recoil = 2, suppression = -2, value = 5 },
  flash_hider = { concealment = -1, recoil = 1, spread = 1, value = 5 },
  suppressor_small = { concealment = -2, alert_size = 6, damage = -1, spread = 2, suppression = 5, value = 2 },
  suppressor_med = { concealment = -3, alert_size = 9, damage = -3, spread = 3, suppression = 10, value = 2 },
  suppressor_large = { concealment = -4, alert_size = 12, damage = -5, spread = 4, suppression = 15, value = 2 },
}

Global.CrimDusk.weapon_parts = {
  custom_stats = {
    -- DMR kits
    wpn_fps_upg_ass_m4_b_beowulf = attachments.dmr_kit,
    wpn_fps_upg_ass_ak_b_zastava = attachments.dmr_kit,
    wpn_fps_ass_g3_b_sniper = attachments.dmr_kit,
    wpn_fps_ass_shak12_body_vks = attachments.dmr_kit,
    wpn_fps_ass_famas_b_sniper = { fire_rate_multiplier = 0.5, ammo_pickup_min_mul = 0.34, ammo_pickup_max_mul = 0.34, movement_speed = 0.95 },
    wpn_fps_ass_vhs_b_sniper = { fire_rate_multiplier = 0.5, ammo_pickup_min_mul = 0.34, ammo_pickup_max_mul = 0.34, movement_speed = 0.95 },
    wpn_fps_ass_galil_fg_sniper = attachments.dmr_kit,

    -- Short barrels
    wpn_fps_ass_g3_b_short = attachments.short_barrel,
    wpn_fps_ass_famas_b_short = attachments.short_barrel,
    wpn_fps_ass_vhs_b_short = attachments.short_barrel,
    wpn_fps_ass_asval_b_proto = attachments.short_barrel,
    wpn_fps_ass_galil_fg_mar = attachments.short_barrel,
    wpn_fps_ass_fal_fg_01 = attachments.short_barrel,
    wpn_fps_ass_scar_b_short = attachments.short_barrel,
    wpn_fps_ass_corgi_b_short = attachments.short_barrel,
    wpn_fps_m4_uupg_b_short = attachments.short_barrel,
    wpn_fps_aug_b_short = attachments.short_barrel,
    wpn_fps_ass_ak5_b_short = attachments.short_barrel,
    wpn_fps_upg_ak_b_draco = attachments.short_barrel,
    wpn_fps_smg_mp5_fg_m5k = attachments.short_barrel,

    wpn_fps_lmg_m134_barrel_short = { movement_speed = 1.25 },
    wpn_fps_lmg_m134_body_upper_light = { movement_speed = 1.25 },

    wpn_fps_upg_i_singlefire = { fire_rate_multiplier = 0.75 },
    wpn_fps_upg_i_autofire = { fire_rate_multiplier = 1.1 },
    wpn_fps_upg_i_burstfire = { fire_rate_multiplier = 1.25 },

    -- Exclusive sets
    wpn_fps_snp_victor_sbr_kit = { fire_rate_multiplier = 5, ammo_pickup_min_mul = 1.05, ammo_pickup_max_mul = 1.05 },
    wpn_fps_m4_upg_fg_mk12 = { fire_rate_multiplier = 1.2, ammo_pickup_min_mul = 0.95, ammo_pickup_max_mul = 0.95 },
    wpn_fps_pis_g17_ck = { armor_piercing_add = 1, can_shoot_through_enemy = true, ammo_pickup_min_mul = 0.8, ammo_pickup_max_mul = 0.8 },
    wpn_fps_pis_deagle_ck = { ammo_pickup_min_mul = 0.75, ammo_pickup_max_mul = 0.75 },
    wpn_fps_sho_supernova_conversion = { can_shoot_through_enemy = true, fire_rate_multiplier = 20 },
    wpn_fps_pis_korth_conversionkit = { ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5 },
    wpn_fps_smg_fmg9_conversion = { falloff_mul = 5 },
    wpn_fps_snp_scout_conversion = { fire_rate_multiplier = 1.67 },
    wpn_fps_sho_sko12_conversion = { falloff_mul = 0.75 },
    wpn_fps_snp_contender_conversion = { armor_piercing_add = -1, can_shoot_through_shield = false },
    wpn_fps_lmg_kacchainsaw_conversionkit = { ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5 },
    wpn_fps_snp_awp_conversion_dragonlore = { fire_rate_multiplier = 0.683 },
    wpn_fps_lmg_hcar_body_conversionkit = { fire_rate_multiplier = 0.3, ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5 },
    wpn_fps_hailstorm_conversion = { fire_rate_multiplier = 4, ammo_pickup_min_mul = 0.5, ammo_pickup_max_mul = 0.5 }
  },

  perks = {
    wpn_fps_snp_victor_sbr_kit = { "fire_mode_burst" },
    wpn_fps_m4_upg_fg_mk12 = { "silencer" },
    wpn_fps_sho_supernova_conversion = { "fire_mode_burst" },
    wpn_fps_sho_ultima_body_standard = { "highlight" },
    wpn_fps_hailstorm_conversion = { "fire_mode_burst" },
  },

  stats = {
    -- Primary gadgets
    wpn_fps_upg_fl_ass_smg_sho_surefire = attachments.light,
    wpn_fps_upg_fl_ass_smg_sho_peqbox = attachments.laser,
    wpn_fps_upg_fl_ass_laser = attachments.stealth_laser,
    wpn_fps_upg_fl_ass_peq15 = attachments.laser_light,
    wpn_fps_upg_fl_ass_utg = attachments.laser_light,
    wpn_fps_upg_fl_dbal_laser = attachments.stealth_laser,

    -- Secondary gadgets
    wpn_fps_upg_fl_pis_tlr1 = attachments.stealth_light,
    wpn_fps_upg_fl_pis_laser = attachments.stealth_laser,
    wpn_fps_upg_fl_pis_perst = attachments.laser,
    wpn_fps_upg_fl_pis_m3x = attachments.light,
    wpn_fps_upg_fl_pis_crimson = attachments.stealth_laser,
    wpn_fps_upg_fl_pis_x400v = attachments.laser_light,

    -- Sights
    wpn_fps_upg_o_eotech = attachments.low_zoom,
    wpn_fps_upg_o_t1micro = attachments.low_zoom,
    wpn_fps_upg_o_docter = attachments.no_zoom,
    wpn_fps_upg_o_acog = attachments.high_zoom,
    wpn_fps_upg_o_aimpoint = attachments.high_zoom,
    wpn_fps_upg_o_aimpoint_2 = attachments.high_zoom, -- Preorder sight
    wpn_fps_upg_o_specter = attachments.piggyback,
    wpn_fps_upg_o_cmore = attachments.no_zoom,
    wpn_fps_upg_o_cs = attachments.piggyback,
    wpn_fps_upg_o_eotech_xps = attachments.no_zoom,
    wpn_fps_upg_o_reflex = attachments.no_zoom,
    wpn_fps_upg_o_rx01 = attachments.low_zoom,
    wpn_fps_upg_o_rx30 = attachments.no_zoom,
    wpn_fps_upg_o_spot = attachments.high_zoom,
    wpn_fps_upg_o_tf90 = attachments.high_zoom,
    wpn_fps_upg_o_fc1 = attachments.no_zoom,
    wpn_fps_upg_o_uh = attachments.low_zoom,
    wpn_fps_upg_o_hamr = attachments.piggyback,
    wpn_fps_upg_o_health = attachments.no_zoom,
    wpn_fps_upg_o_bmg = attachments.high_zoom,
    wpn_fps_upg_o_atibal = attachments.piggyback,
    wpn_fps_upg_o_poe = attachments.high_zoom,
    wpn_fps_upg_o_leupold = attachments.scope,
    wpn_fps_upg_o_box = attachments.scope,
    wpn_fps_upg_o_northtac = attachments.scope,
    wpn_fps_upg_o_schmidt = { concealment = -1, recoil = 1, spread = 2, zoom = 8, value = 9 },
    wpn_fps_upg_o_schmidt_magnified = { gadget_zoom = 5, value = 1 },
    wpn_fps_upg_winchester_o_classic = attachments.scope,
    wpn_fps_upg_o_mbus_pro = attachments.sniper_iron,
    wpn_fps_snp_siltstone_iron_sight = attachments.sniper_iron,
    wpn_fps_snp_model70_iron_sight = attachments.sniper_iron,
    wpn_fps_snp_awp_o_irons = attachments.sniper_iron,
    wpn_fps_snp_sbl_o_standard = attachments.sniper_iron,
    wpn_fps_snp_qbu88_o_standard = attachments.sniper_iron,
    wpn_fps_snp_mosin_iron_sight = attachments.sniper_iron,
    wpn_upg_o_marksmansight_rear = attachments.iron_sight,
    wpn_fps_upg_o_ak_scopemount = { value = 2 }, -- AK scope mount
    wpn_fps_upg_o_dardar = attachments.no_zoom,
    wpn_fps_upg_contender_o_ironsight = attachments.iron_sight,
    wpn_fps_snp_scout_o_iron_up = attachments.iron_sight,
    wpn_fps_snp_perry_iron_sight = attachments.iron_sight,

    -- Pistol sights
    wpn_fps_upg_o_rmr = { concealment = -1, recoil = 1, value = 6 },
    wpn_fps_upg_o_rikt = { concealment = -2, recoil = 2, value = 6 },
    wpn_fps_upg_o_rms = { value = 4 },

    -- Secondary sights
    wpn_fps_upg_o_45rds = { concealment = -2, recoil = 1, spread = -1, value = 4 },
    wpn_fps_upg_o_45rds_v2 = { concealment = -2, recoil = 1, spread = -1, value = 4 },
    wpn_fps_upg_o_xpsg33_magnifier = { concealment = -2, recoil = -1, spread = 1, value = 4 },
    wpn_fps_upg_o_45iron = { value = 4 },
    wpn_fps_upg_o_45steel = { value = 4 },
    wpn_fps_upg_o_sig = { concealment = -2, recoil = -1, spread = 1, value = 4 },

    -- Upper receiver
    wpn_fps_upg_ak_body_upperreceiver_zenitco = { recoil = 1, spread = -1, value = 1 },

    -- Lower receiver
    wpn_fps_ass_tkb_body_pouch = { concealment = -2, extra_mags = 1, recoil = 1, spread = -1, value = 1 },
    wpn_fps_lmg_m134_body_upper_light = { extra_ammo = -250, recoil = 3, spread = -3, value = 1, desc = true },

    -- DMR kits
    wpn_fps_upg_ass_m4_b_beowulf = { concealment = -4, damage = 50, recoil = -10, spread = 4, value = 1 },
    wpn_fps_upg_ass_ak_b_zastava = { concealment = -4, damage = 49, recoil = -3, spread = 2, value = 1 },
    wpn_fps_ass_g3_b_sniper = { concealment = -2, damage = 50, extra_ammo = -10, recoil = -1, spread = 2, value = 2 },
    wpn_fps_ass_shak12_body_vks = { damage = 49, recoil = -3, spread = 2, total_ammo_mod = -12, value = 1 },
    wpn_fps_ass_famas_b_sniper = { concealment = -4, damage = 51, recoil = -10, spread = 4, value = 1 },
    wpn_fps_ass_vhs_b_sniper = { concealment = -4, damage = 51, recoil = -10, spread = 4, value = 1 },
    wpn_fps_ass_galil_fg_sniper = { concealment = -4, damage = 43, recoil = -10, spread = 4, value = 1 },
    wpn_fps_smg_mp5_m_straight = { concealment = -1, damage = 8, recoil = -5, value = 1 },

    -- Short barrels
    wpn_fps_ass_g3_b_short = { concealment = 4, damage = -8, recoil = 5, spread = -4, value = 2 },
    wpn_fps_lmg_m134_barrel_short = { concealment = 3, extra_ammo = -250, recoil = 3, spread = -3, value = 1, desc = true },
    wpn_fps_ass_galil_fg_mar = { concealment = 4, damage = -8, recoil = 2, spread = -4, value = 2 },
    wpn_fps_ass_famas_b_short = { concealment = 2, damage = -6, recoil = 2, spread = -4, value = 2 },
    wpn_fps_ass_scar_b_short = { concealment = 2, damage = -26, recoil = 2, spread = -4, value = 2 },
    wpn_fps_ass_corgi_b_short = { concealment = 4, damage = -6, recoil = 2, spread = -4, value = 2 },
    wpn_fps_m4_uupg_b_short = { concealment = 2, damage = -8, recoil = 2, spread = -4, value = 2 },
    wpn_fps_aug_b_short = { concealment = 4, damage = -8, recoil = 2, spread = -4, value = 2 },
    wpn_fps_ass_vhs_b_short = { concealment = 2, damage = -6, recoil = 2, spread = -4, value = 2 },
    wpn_fps_ass_asval_b_proto = { concealment = 4, damage = -6, recoil = 2, spread = -4, value = 2 },
    wpn_fps_ass_ak5_b_short = { concealment = 2, damage = -8, recoil = 2, spread = -4, value = 2 },
    wpn_fps_ass_fal_fg_01 = { concealment = 4, damage = -8, recoil = 2, spread = -4, value = 2 },
    wpn_fps_upg_ak_b_draco = { concealment = 4, damage = -8, recoil = 2, spread = -4, value = 2 },
    wpn_fps_smg_mp5_fg_m5k = { concealment = 3, damage = -6, recoil = 2, spread = -4, value = 2 },
    wpn_fps_sho_boot_b_short = { concealment = 1, extra_ammo = -1, recoil = -2, spread = -2, value = 1 },

    -- Long barrels
    wpn_fps_lmg_m134_barrel_extreme = { concealment = -1, recoil = -3, spread = 3, value = 1 },
    wpn_fps_snp_sbl_b_long = { concealment = -1, extra_ammo = -1, recoil = 1, spread = 2, value = 1 },
    wpn_fps_snp_winchester_b_long = { concealment = -2, extra_ammo = 2, recoil = 1 },
    wpn_fps_sho_boot_b_long = { concealment = -1, extra_ammo = 1, recoil = 1, spread = 1, value = 1 },
    wpn_fps_sho_m590_b_long = { concealment = -1, extra_ammo = 3, recoil = 1, spread = 1, value = 1 },

    -- Fire mode
    wpn_fps_upg_i_singlefire = { recoil = -3, spread = 2, value = 5 },
    wpn_fps_upg_i_autofire = { recoil = 2, spread = -1, value = 8 },
    wpn_fps_upg_i_burstfire = { recoil = -2, spread = 1, value = 8 },

    -- Short magazines
    wpn_fps_upg_m4_m_straight_vanilla = { reload = 10, extra_mags = 1 },
    wpn_fps_upg_m4_m_straight = { concealment = 1, extra_ammo = -10, reload = 10, extra_mags = 1, value = 2 },
    wpn_fps_smg_schakal_m_short = { concealment = 1, extra_ammo = -5, reload = 2, recoil = -1, value = 1 },
    wpn_fps_smg_sterling_m_short = { concealment = 1, extra_ammo = -18, reload = 4, value = 1 },

    -- Recoil magazines
    wpn_fps_ass_l85a2_m_emag = attachments.recoilmag,
    wpn_fps_upg_m4_m_l5 = attachments.recoilmag,
    wpn_fps_upg_m4_m_pmag = attachments.recoilmag,
    wpn_fps_upg_ak_m_uspalm = attachments.recoilmag,

    -- Quickpull magazines
    wpn_fps_smg_p90_m_strap = attachments.quickpull,
    wpn_fps_ass_aug_m_quick = attachments.quickpull,
    wpn_fps_m4_upg_m_quick = attachments.quickpull,
    wpn_fps_upg_ak_m_quick = attachments.quickpull,
    wpn_fps_ass_g36_m_quick = attachments.quickpull,
    wpn_fps_smg_sr2_m_quick = attachments.quickpull,

    wpn_fps_smg_mac10_m_quick = { concealment = -3, extra_ammo = 10, extra_mags = -2, reload = -1, value = 2 },

    -- Extended magazines
    wpn_fps_upg_m4_m_quad = attachments.quadstack,
    wpn_fps_upg_ak_m_quad = attachments.quadstack,

    wpn_fps_pis_g18c_m_mag_33rnd = { concealment = -2, extra_ammo = 10, extra_mags = -1, reload = -2, recoil = 1, value = 6 },
    wpn_fps_pis_p226_m_extended = { concealment = -2, extra_ammo = 12, extra_mags = -1, reload = -2, recoil = 1, value = 1 },
    wpn_fps_pis_1911_m_extended = { concealment = -2, extra_ammo = 4, extra_mags = -1, reload = -2, recoil = 1, value = 1 },
    wpn_fps_pis_1911_m_big = { concealment = -3, extra_ammo = 7, extra_mags = -1, reload = -3, recoil = 2, value = 2 },
    wpn_fps_pis_beretta_m_extended = { concealment = -2, extra_ammo = 5, extra_mags = -1, reload = -2, recoil = 1, value = 2 },
    wpn_fps_pis_type54_m_ext = { concealment = -1, extra_ammo = 6, extra_mags = -1, reload = -2, recoil = 1, value = 1 },
    wpn_fps_pis_lemming_m_ext = { concealment = -1, extra_ammo = 10, extra_mags = -1, reload = -2, recoil = 1, value = 1 },
    wpn_fps_pis_beer_m_extended = { concealment = -1, extra_ammo = 5, extra_mags = -1, reload = -2, recoil = 1, value = 3 },
    wpn_fps_pis_czech_m_extended = { concealment = -1, extra_ammo = 6, extra_mags = -1, reload = -2, recoil = 1, value = 1 },
    wpn_fps_smg_mp7_m_extended = { concealment = -2, extra_ammo = 20, extra_mags = -2, reload = -2, recoil = 1, value = 1 },
    wpn_fps_smg_mac10_m_extended = { concealment = -2, extra_ammo = 10, extra_mags = -1, reload = -2, recoil = 1, value = 2 },
    wpn_fps_smg_scorpion_m_extended = { concealment = -3, extra_mags = -2, reload = 5, recoil = 2, value = 1 },
    wpn_fps_smg_mp9_m_extended = { concealment = -1, extra_ammo = 10, extra_mags = -1, reload = -2, recoil = 1, value = 4 },
    wpn_fps_smg_schakal_m_long = { concealment = -2, extra_ammo = 10, extra_mags = -1, reload = -2, recoil = 1, value = 1 },
    wpn_fps_smg_speen_magazine_extended = { concealment = -1, extra_ammo = 10, extra_mags = -2, reload = -2, value = 3 },
    wpn_fps_smg_tec9_m_extended = { concealment = -1, extra_ammo = 14, extra_mags = -1, reload = -2, value = 4 },
    wpn_fps_smg_sterling_m_long = { concealment = -1, extra_ammo = 18, extra_mags = -2, reload = -2, value = 1 },
    wpn_fps_lmg_hcar_m_stick = { extra_ammo = 10, reload = -2, extra_mags = -1, value = 3 },
    wpn_fps_lmg_hcar_m_drum = { extra_ammo = 40, reload = -4, extra_mags = -3, value = 3 },
    wpn_fps_sho_basset_m_extended = { concealment = -2, extra_ammo = 5, reload = -4, extra_mags = -1, value = 1 },
    wpn_fps_sho_aa12_mag_drum = { concealment = -4, extra_ammo = 12, reload = -4, extra_mags = -1, value = 1 },
    wpn_fps_m4_uupg_m_std = { concealment = -1, extra_ammo = 10, value = 1 },
    wpn_fps_sho_bleckert_magazine_horse = { concealment = -1, extra_ammo = 2, reload = -1, value = 5 },
    wpn_fps_smg_shepheard_mag_extended = { extra_ammo = 10, reload = -2, extra_mags = -1, value = 1 },

    -- Weird mags
    wpn_fps_m4_uupg_m_strike = { concealment = -1, suppression = -2, extra_mags = -1, extra_ammo = 2, value = 5, desc = true },

    -- Barrel Extensions
    wpn_fps_upg_ns_ass_smg_stubby = attachments.flash_hider,
    wpn_fps_upg_ns_ass_smg_tank = attachments.muzzle_brake,
    wpn_fps_upg_ns_ass_smg_firepig = attachments.flash_hider,
    wpn_fps_upg_ass_ns_jprifles = attachments.muzzle_brake,
    wpn_fps_upg_ass_ns_linear = attachments.flash_hider,
    wpn_fps_upg_ass_ns_surefire = attachments.muzzle_brake,
    wpn_fps_upg_ass_ns_battle = attachments.flash_hider,
    wpn_fps_upg_ns_ass_smg_v6 = attachments.muzzle_brake,
    wpn_fps_lmg_hk51b_ns_jcomp = attachments.muzzle_brake,
    wpn_fps_ass_shak12_ns_muzzle = attachments.muzzle_brake,
    wpn_fps_lmg_kacchainsaw_ns_muzzle = attachments.flash_hider,
    wpn_fps_upg_pis_ns_flash = attachments.flash_hider,
    wpn_fps_upg_ns_pis_ipsccomp = attachments.flash_hider,
    wpn_fps_upg_ns_pis_meatgrinder = attachments.flash_hider,
    wpn_fps_upg_ns_pis_typhoon = attachments.muzzle_brake,
    wpn_fps_upg_ak_ns_zenitco = attachments.muzzle_brake,
    wpn_fps_upg_ak_ns_jmac = attachments.flash_hider,
    wpn_fps_snp_siltstone_ns_variation_b = attachments.flash_hider,
    wpn_fps_upg_ns_shot_shark = attachments.muzzle_brake,
    wpn_fps_upg_shot_ns_king = attachments.flash_hider,
    wpn_fps_upg_ns_duck = { concealment = -2, value = 1, spread_multi = { 2, 0.5 } },

    -- Small suppressors
    wpn_fps_upg_ns_ass_smg_small = attachments.suppressor_small,
    wpn_fps_upg_ns_pis_small = attachments.suppressor_small,
    wpn_fps_lmg_kacchainsaw_ns_suppressor = attachments.suppressor_small,
    wpn_fps_upg_ns_shot_thick = attachments.suppressor_small,

    -- Medium suppressors
    wpn_fps_upg_ns_ass_smg_medium = attachments.suppressor_med,
    wpn_fps_upg_ns_pis_medium = attachments.suppressor_med,
    wpn_fps_upg_ns_sho_salvo_large = attachments.suppressor_med,
    wpn_fps_upg_ns_pis_medium_slim = attachments.suppressor_med,
    wpn_fps_upg_ns_pis_medium_gem = attachments.suppressor_med,
    wpn_fps_upg_ns_pis_putnik = attachments.suppressor_med,
    wpn_fps_upg_ak_ns_tgp = attachments.suppressor_med,

    -- Large suppressors
    wpn_fps_upg_ns_ass_smg_large = attachments.suppressor_large,
    wpn_fps_upg_ns_pis_large = attachments.suppressor_large,
    wpn_fps_ass_shak12_ns_suppressor = attachments.suppressor_large,
    wpn_fps_upg_ns_pis_large_kac = attachments.suppressor_large,
    wpn_fps_upg_ns_pis_jungle = attachments.suppressor_large,
    wpn_fps_upg_ns_ass_pbs1 = attachments.suppressor_large,
    wpn_fps_snp_siltstone_b_silenced = attachments.suppressor_large,
    wpn_fps_smg_mp7_b_suppressed = attachments.suppressor_large,
    wpn_fps_snp_perry_barrel_short_supp = attachments.suppressor_large,

    -- Custom suppressors
    wpn_fps_upg_ns_ass_filter = { concealment = -3, alert_size = 6, damage = -3, suppression = 5, value = 2 },
    wpn_fps_smg_mp5_fg_mp5sd = { concealment = -2, alert_size = 12, damage = -3, spread = 4, suppression = 15, value = 2 },
    wpn_fps_snp_victor_ns_omega = { concealment = -2, alert_size = 9, spread = 1, suppression = 5, value = 1 },

    -- Stocks
    wpn_fps_snp_scout_s_pads_one = { concealment = 1, recoil = -1, spread = -1 },

    -- Exclusive sets
    wpn_fps_snp_victor_sbr_kit = { concealment = 1, damage = -41, recoil = 8, spread = -4, extra_mags = 1, value = 1, desc = true },
    wpn_fps_m4_upg_fg_mk12 = { concealment = -5, damage = 10, alert_size = 12, recoil = -5, spread = -5, extra_mags = -1, suppression = 15, value = 4, desc = true },
    wpn_fps_pis_g17_ck = { concealment = -2, damage = 34, suppression = -2, value = 1, desc = true },
    wpn_fps_pis_deagle_ck = { concealment = -3, damage = 40, recoil = -4, spread = -2, suppression = -2, value = 1, desc = true },
    wpn_fps_pis_korth_conversionkit = { damage = -48, value = 8, desc = true },
    wpn_fps_sho_supernova_conversion = { concealment = -2, extra_ammo = 3, recoil = -8, spread = 4, value = 9, desc = true },
    wpn_fps_sho_ultima_body_kit = { concealment = -2, damage = -10, recoil = 4, spread = 4, value = 8 },
    wpn_fps_smg_fmg9_conversion = { concealment = -4, extra_mags = -1, recoil = 2, alert_size = 12, spread = 3, suppression = 15, value = 6 },
    wpn_fps_snp_scout_conversion = { concealment = 1, damage = -25, extra_ammo = 2, recoil = 4, spread = -2, reload = 2, value = 1 },
    wpn_fps_sho_sko12_conversion = { concealment = -2, damage = -5, extra_mags = -1, value = 1, desc = true },
    wpn_fps_ass_tkb_conversion = { concealment = -4, recoil = 4, spread = -8, value = 5 },
    wpn_fps_snp_contender_conversion = { damage = 25, value = 3, spread = -6, desc = true },
    wpn_fps_lmg_kacchainsaw_conversionkit = { damage = -12, value = 8, desc = true },
    wpn_fps_snp_awp_conversion_dragonlore = { concealment = -5, damage = 60, extra_mags = -1, value = 10, desc = true },
    wpn_fps_snp_awp_conversion_wildlands = { concealment = -4, damage = -20, extra_ammo = -1, extra_mags = -1, value = 6, desc = true },
    wpn_fps_lmg_hcar_body_conversionkit = { concealment = -4, damage = 60, recoil = -6, spread = 2, extra_ammo = 40, extra_mags = -3, value = 7, desc = true },
    wpn_fps_hailstorm_conversion = { spread = -14, recoil = -8, spread_multi = { 2, 0.5 }, value = 1, desc = true },
  }
}