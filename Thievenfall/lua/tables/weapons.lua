Global.CrimDusk.weapons = {}

--[[
Weapons fall into classes. Each class has subclasses.
Classes and subclasses dictate the core weapon stats.
Low damage rifles will all deal the same damage, etc.

The following values exist:
**dmg**: can be a direct damage value, but should be a lookup string to find the correct damage subclass.
**dmgmult**: allows overriding the damage multiplier that exists for some weapons (snipers, etc).
**ap**: lookup string to determine the type of penetration the weapon uses.
**pellets**: overrides the number of shots the weapon fires (shotguns, etc).

**mag:** overrides base magazine capacity.
**nummags**: overrides max number of magazines.
**acc**: overrides base spread index.
**stab**: overrides base recoil index.
**reload**: overrides base reload speed.
**rof**: overrides fire rate. value assigned as rpm, converted to correct format later.
**pickup**: overrides ammo pickup if needed. can assign table directly, recommended to use lookup string.

**chamber**: number of rounds this weapon can chamber. defaults to 1 if not assigned.
**magdump**: whether this weapon should lose unfired & unchambered rounds on reload. no effect on hand-loaded weapons.

**mode**: overrides default fire mode.
**burst**: shots per burst. defaults to 3 if not assigned.
**burst_cd**: time between bursts. default is derived from fire rate, otherwise.
]]

Global.CrimDusk.weapons.classes = {
  rifles = {
    hailstorm = { dmg = 12, chamber = 0, nummags = 2, burst = 240 },

    famas = { dmg = "low", acc = 19, mag = 25, magdump = true, mode = "burst" },
    asval = { dmg = "low", mag = 20, magdump = true, nummags = 5 },
    vhs = { dmg = "low" },
    komodo = { dmg = "low", magdump = true },
    m16 = { dmg = "low", mag = 20, reload = 20, magdump = true },
    tkb = { dmg = "low", nummags = 2, chamber = 3 },
    l85a2 = { dmg = "low" },
    hajk = { dmg = "low", magdump = true },
    groza = { dmg = "low", nummags = 5 },

    corgi = { dmg = "med" },
    s552 = { dmg = "med", acc = 19 },
    sub2000 = { dmg = "med" },
    g36 = { dmg = "med", acc = 19 },
    ak5 = { dmg = "med" },
    fal = { dmg = "med", nummags = 5 },
    galil = { dmg = "med", acc = 19, mag = 25, magdump = true },
    tecci = { dmg = "med", nummags = 2, acc = 11 },
    flint = { dmg = "med" },

    new_m4 = { dmg = "high", acc = 19 },
    aug = { dmg = "high", magdump = true },
    ak74 = { dmg = "high", acc = 16, magdump = true },
    contraband = { dmg = "high", nummags = 5 },
    g3 = { dmg = "high", mag = 20, nummags = 5 },
    amcar = { dmg = "high", acc = 16 },
    new_m14 = { dmg = "high", mag = 20, nummags = 5 },

    scar = { dmg = "vhigh", mag = 20, magdump = true },
    akm = { dmg = "vhigh" },
    akm_gold = { dmg = "vhigh" },
    shak12 = { dmg = "vhigh", acc = 16, mag = 20, magdump = true },
  },

  shotguns = {
    striker = { dmg = "base", nummags = 2, acc = 5, chamber = 0 },
    basset = { dmg = "base", acc = 3 },
    rota = { dmg = "base", nummags = 2, acc = 5, chamber = 0 },
    sko12 = { dmg = "base", acc = 3, mag = 26 },
    saiga = { dmg = "base", acc = 3, mag = 5, reload = 20 },
    aa12 = { dmg = "base", acc = 3, reload = 20 },
    serbu = { dmg = "base", mag = 3, nummags = 2, acc = 5 },
    ultima = { dmg = "base", nummags = 2, acc = 5 },
    judge = { dmg = "base", nummags = 2, acc = 5, chamber = 0 },
    spas12 = { dmg = "base", nummags = 2, acc = 5 },
    r870 = { dmg = "base", nummags = 2, acc = 9, mag = 8 },
    benelli = { dmg = "base", nummags = 2, acc = 5, mag = 7 },
    ksg = { dmg = "base", pellets = 6, nummags = 2, acc = 9, rof = 400, mode = "burst", burst = 2, burst_cd = 0.575 },
    m1897 = { dmg = "base", nummags = 2, acc = 9, mag = 5 },
    supernova = { dmg = "base", nummags = 2, acc = 9, mag = 4, burst = 15 },
    m37 = { dmg = "base", nummags = 2, acc = 9, mag = 4 },
    m590 = { dmg = "base", nummags = 2, acc = 5, mag = 5 },
    boot = { dmg = "base", mag = 5, nummags = 2, acc = 17 },
    b682 = { dmg = "base", nummags = 5, acc = 17, chamber = 0 },
    huntsman = { dmg = "base", acc = 17, stab = 5, magdump = true, nummags = 5, chamber = 0, rof = 2000, mode = "burst", burst = 2 },
    coach = { dmg = "base", nummags = 5, acc = 17, chamber = 0 },
    bleckert = { dmg = "base", nummags = 2, acc = 5, chamber = 0 },
  },

  lmgs = {
    mg42 = { dmg = "low", ap = "none", mag = 50, chamber = 0, magdump = true },
    kacchainsaw = { dmg = "low", ap = "none", mag = 200, chamber = 0 },
    m249 = { dmg = "low", ap = "none", chamber = 0 },

    hk21 = { dmg = "med", ap = "none" },
    hk51b = { dmg = "med", ap = "none", mag = 26, nummags = 4, magdump = true },
    par = { dmg = "med", ap = "none", mag = 100, chamber = 0 },

    rpk = { dmg = "high", ap = "none", mag = 75, magdump = true },
    hcar = { dmg = "high", ap = "none", nummags = 5 },
    m60 = { dmg = "high", ap = "none", chamber = 0, magdump = true }
  },

  snipers = {
    bessy = { dmgmult = 1, dmg = 50, ap = "none", chamber = 0 },
    m95 = { dmgmult = 100, dmg = 15, ap = "full" },

    wa2000 = { dmg = "low", ap = "none", mag = 6 },
    siltstone = { dmg = "low", ap = "none" },
    qbu88 = { dmg = "low", ap = "none" },
    tti = { dmg = "low", ap = "none" },
    victor = { dmg = "low", acc = 21, ap = "none", mag = 20 },
    ching = { dmg = "low", ap = "none", rof = 150, chamber = 0, magdump = true },

    msr = { dmg = "low", ap = "basic" },
    winchester1874 = { dmg = "low", ap = "basic", mag = 12, nummags = 2 },
    scout = { dmg = "low", acc = 21, ap = "basic", reload = 25 },
    r700 = { dmg = "low", ap = "basic", mag = 5 },

    r93 = { dmg = "high", ap = "shields", mag = 5 },
    model70 = { dmg = "high", ap = "shields" },
    perry = { dmg = "high", ap = "shields" },
    desertfox = { dmg = "high", ap = "shields" },
    mosin = { dmg = "high", ap = "shields" },
    contender = { dmg = "high", ap = "shields", chamber = 0 },
    awp = { dmgmult = 5, dmg = 40, ap = "shields", rof = 60, mag = 5 },
    sbl = { dmg = "high", ap = "basic", mag = 6, nummags = 2 }
  },

  pistols = {
    glock_18c = { dmg = "auto", mag = 19, magdump = true },
    x_g18c = { dmg = "auto", mag = 19, nummags = 3, magdump = true },
    czech = { dmg = "auto", mag = 19, magdump = true },

    stech = { dmg = "low" },
    beer = { dmg = "low", mode = "burst" },
    b92fs = { dmg = "low", mag = 15, magdump = true },
    glock_17 = { dmg = "low", mag = 19, magdump = true },
    x_g17 = { dmg = "low", mag = 19, nummags = 3 },
    ppk = { dmg = "low", mag = 7, nummags = 5, magdump = true },
    legacy = { dmg = "low", magdump = true },
    shrew = { dmg = "low", mag = 7, nummags = 5 },
    g26 = { dmg = "low", mag = 12 },
    jowi = { dmg = "low", mag = 12, nummags = 3, chamber = 2, magdump = true }, -- Akimbo G26
    holt = { dmg = "low" },
    maxim9 = { dmg = "low", magdump = true },
    pl14 = { dmg = "low", mag = 14, magdump = true },
    packrat = { dmg = "low", mag = 17 },
    welrod = { dmg = "low", mag = 6, nummags = 5 },
    sparrow = { dmg = "low", mag = 16, magdump = true },

    p226 = { dmg = "med", mag = 10, magdump = true },
    colt_1911 = { dmg = "med", mag = 8, nummags = 5, magdump = true },
    x_1911 = { dmg = "med", mag = 8, nummags = 4, magdump = true },
    m1911 = { dmg = "med", mag = 7, nummags = 5, magdump = true },
    c96 = { dmg = "med" },
    type54 = { dmg = "med", mag = 8, nummags = 5, magdump = true },
    breech = { dmg = "med", nummags = 5 },
    hs2000 = { dmg = "med" },
    pmm = { dmg = "med" },
    usp = { dmg = "med", mag = 12, magdump = true },
    g22c = { dmg = "med", mag = 17, magdump = true },

    lemming = { dmg = "high", ap = "basic", mag = 20, nummags = 3 },
    model3 = { dmg = "high", chamber = 0, nummags = 2 }
  },

  revolvers = {
    deagle = { dmg = "low", mag = 9, magdump = true },
    mateba = { dmg = "low", ap = "none", magdump = true, chamber = 0 },
    x_2006m = { dmg = "low", ap = "none", mag = 6, magdump = true, chamber = 0 },
    korth = { dmg = "low", ap = "none", magdump = true, chamber = 0 },

    peacemaker = { dmgmult = 1, dmg = 100, ap = "basic", chamber = 0 },

    new_raging_bull = { dmg = "high", ap = "basic", rof = 120, acc = 21, stab = 1, magdump = true, chamber = 0 },
    x_rage = { dmg = "high", ap = "basic", rof = 120, acc = 11, stab = 1, mag = 6, magdump = true, chamber = 0 },
    chinchilla = { dmg = "high", ap = "basic", rof = 240, acc = 9, stab = 21, magdump = true, chamber = 0 },

    rsh12 = { dmg = 75, ap = "shields", rof = 90, magdump = true, chamber = 0 }
  },

  smgs = {
    cobray = { dmg = "vlow", chamber = 0 },
    pm9 = { dmg = "vlow" },
    fmg9 = { dmg = "vlow", mag = 33 },
    baka = { dmg = "vlow" },
    polymer = { dmg = "vlow" },
    mac10 = { dmg = "vlow", chamber = 0, mag = 30 },
    mp7 = { dmg = "vlow", nummags = 5 },
    mp9 = { dmg = "vlow", mag = 20, nummags = 5 },
    scorpion = { dmg = "vlow", nummags = 5 },

    tec9 = { dmg = "low", mag = 36 },
    p90 = { dmg = "low", ap = "basic", nummags = 2 },
    vityaz = { dmg = "low" },
    new_mp5 = { dmg = "low" },
    x_mp5 = { dmg = "low", mag = 30, nummags = 3, magdump = true },
    shepheard = { dmg = "low", nummags = 5 },
    uzi = { dmg = "low", chamber = 0, mag = 32 },
    m45 = { dmg = "low", chamber = 0, mag = 36 },

    sr2 = { dmg = "med", ap = "basic", mag = 30 },
    speen = { dmg = "med", mag = 19, nummags = 5 },
    sterling = { dmg = "med", mag = 32, chamber = 0 },
    schakal = { dmg = "med" },
    olympic = { dmg = "med", mag = 20, reload = 20 },
    erma = { dmg = "med", chamber = 0, mag = 32 },
    coal = { dmg = "med", nummags = 2 },
    m1928 = { dmg = "med", chamber = 0, nummags = 2 },

    akmsu = { dmg = "high", magdump = true },
  },

  special = {
    flamethrower_mk2 = { dmg = "flame", pickup = "none", chamber = 0 },
    system = { dmg = "flame", pickup = "none", chamber = 0 },
    money = { dmg = "flame", pickup = "none", chamber = 0 },

    hunter = { dmg = "xlow", pickup = "none", nummags = 15, chamber = 0 },
    ecp = { dmg = "xlow", pickup = "none", magdump = false, chamber = 0 },
    arblast = { dmg = "xhigh", pickup = "none", nummags = 5, chamber = 0 },
    frankish = { dmg = "xhigh", pickup = "none", nummags = 10, chamber = 0 },

    plainsrider = { dmg = "rpg", pickup = "none", nummags = 15, chamber = 0 },
    long = { dmgmult = 10, dmg = "bow", pickup = "none", nummags = 10, chamber = 0 },
    elastic = { dmgmult = 10, dmg = "bow", pickup = "none", nummags = 10, chamber = 0 },

    rpg7 = { dmg = "rpg", pickup = "none", nummags = 3, chamber = 0 },
    ray = { dmgmult = 25, dmg = "rpg", pickup = "none", chamber = 0 },

    shuno = { dmg = "mini", pickup = "none", chamber = 0 },
    m134 = { dmg = "mini", ap = "none", pickup = "none", chamber = 0 },

    china = { dmgmult = 1, dmg = "gl", pickup = "none", chamber = 0 },
    ms3gl = { dmgmult = 1, dmg = "gl", pickup = "none", chamber = 0 },
    arbiter = { dmgmult = 1, dmg = "gl", pickup = "none", mag = 6, chamber = 0 },
    gre_m79 = { dmgmult = 2, dmg = "gl", pickup = "none", nummags = 3, chamber = 0 },
    slap = { dmgmult = 2, dmg = "gl", pickup = "none", nummags = 3, chamber = 0 },
    m32 = { dmgmult = 2, dmg = "gl", pickup = "none", chamber = 0 },
    flun = { dmg = 20, pickup = "none", nummags = 10, chamber = 0 },

    saw = { chamber = 0 },
    saw_secondary = { chamber = 0 }
  }
}

local DamageType = { Lowest = 18, Low = 24, Medium = 32, High = 40, VeryHigh = 66, Highest = 80 }
Global.CrimDusk.weapons.damage = {
  rifles = { low = DamageType.Low, med = DamageType.Medium, high = DamageType.High, vhigh = DamageType.VeryHigh },
  shotguns = { base = 20 },
  lmgs = { low = DamageType.Low, med = DamageType.Medium, high = DamageType.High },
  snipers = { low = 75, high = 50 }, -- low x2, high x4
  pistols = { auto = DamageType.Lowest, low = DamageType.Medium, med = DamageType.High, high = DamageType.VeryHigh },
  revolvers = { low = DamageType.Highest, high = 120 },
  smgs = { vlow = DamageType.Lowest, low = DamageType.Low, med = DamageType.Medium, high = DamageType.High },
  special = { flame = 4, xlow = 12, xhigh = 20, rpg = 15, mini = 23, bow = 30, gl = 150 }
}

Global.CrimDusk.weapons.ap = {
  none = { enemy = true },
  basic = { ap = 1, enemy = true },
  shields = { ap = 1, enemy = true, shield = true },
  full = { ap = 1, enemy = true, shield = true, wall = true }
}

Global.CrimDusk.weapons.spread = {
  rifles = { -- Baseline. Solid when stationary, worse but not unusable when moving.
    standing = 2, crouching = 1, steelsight = 1.25,
    moving_standing = 4, moving_crouching = 2, moving_steelsight = 1
  },
  shotguns = { -- Unaffected by movement.
    standing = 2.5, crouching = 1.5, steelsight = 1.2,
    moving_standing = 2.5, moving_crouching = 1.5, moving_steelsight = 1
  },
  lmgs = { -- The action movie experience.
    standing = 4, crouching = 3, steelsight = 1.2,
    moving_standing = 2, moving_crouching = 1.5, moving_steelsight = 1
  },
  snipers = { -- Incredibly precise while stationary, dogshit otherwise.
    standing = 1, crouching = 0.5, steelsight = 1.5,
    moving_standing = 8, moving_crouching = 4, moving_steelsight = 1
  },
  pistols = { -- Secondary baseline. All around solid, but leaves something to be desired.
    standing = 3, crouching = 2, steelsight = 1.2,
    moving_standing = 4.5, moving_crouching = 2.5, moving_steelsight = 1
  },
  revolvers = { -- The sniper rifles of the pistol world.
    standing = 1.5, crouching = 1, steelsight = 1.25,
    moving_standing = 6, moving_crouching = 4, moving_steelsight = 1
  },
  smgs = { -- Worse than pistol, but unaffected by movement.
    standing = 4, crouching = 3, steelsight = 1.2,
    moving_standing = 4, moving_crouching = 3, moving_steelsight = 1
  },
  special = { -- All special weapons use this. May be too broad?
    standing = 1, crouching = 1, steelsight = 1.25,
    moving_standing = 2, moving_crouching = 2, moving_steelsight = 1
  }
}

Global.CrimDusk.weapons.magazines = { -- reserve + loaded in gun
  rifles = 4, shotguns = 3, lmgs = 2, snipers = 3, pistols = 4, revolvers = 2, smgs = 4, special = 2
}

Global.CrimDusk.weapons.pickup = {
  none = { 0, 0 }, flame = { 18, 22 }
}

Global.CrimDusk.weapons.akimbo = { jowi = true, x_g17 = true, x_mp5 = true, x_1911 = true, x_2006m = true, x_rage = true, x_g18c = true }

Global.CrimDusk.weapons.crew = {
  new_mp5 = "mp5_crew", new_m4 = "m4_crew", new_m14 = "m14_crew", new_raging_bull = "raging_bull_crew",
  glock_17 = "g17_crew", b92fs = "beretta92_crew", glock_18c = "glock_18_crew", colt_1911 = "c45_crew"
}

-- Projectile damage
local Grenade = 40

local HighLauncher = 30
local LowLauncher = 15
local ShockLauncher = 1

local Bow = 15
local BowPoison = Bow * 0.75
local BowExp = Bow * 1.5

local Crossbow = Bow * 0.8
local CrossbowPoison = Crossbow * 0.75
local CrossbowExp = Crossbow * 1.5

Global.CrimDusk.weapons.projectile_damage = {

  -- frags
  frag = Grenade, dynamite = Grenade, dada_com = Grenade, frag_com = Grenade * 0.25, sticky_grenade = Grenade, no69 = Grenade,

  -- special grenades
  wpn_gre_electric = ShockLauncher * 2.5, poison_gas_grenade = 0, molotov = 0, fir_com = 0,

  -- thrown
  wpn_prj_four = 10, wpn_prj_ace = 0.2, wpn_prj_jav = 150, wpn_prj_hur = 50, wpn_prj_target = 50, xmas_snowball = 15,


  -- frag launchers
  launcher_frag = HighLauncher, launcher_frag_slap = HighLauncher,
  launcher_frag_m32 = HighLauncher, launcher_frag_china = LowLauncher, launcher_frag_arbiter = LowLauncher, launcher_frag_ms3gl = LowLauncher,

  -- incendiary launchers
  launcher_incendiary = 0, launcher_incendiary_slap = 0,
  launcher_incendiary_m32 = 0, launcher_incendiary_china = 0, launcher_incendiary_arbiter = 0, launcher_incendiary_ms3gl = 0,

  -- shock launchers
  launcher_electric = ShockLauncher, launcher_electric_slap = ShockLauncher,
  launcher_electric_m32 = ShockLauncher, launcher_electric_china = ShockLauncher, launcher_electric_arbiter = ShockLauncher, launcher_electric_ms3gl = ShockLauncher,

  -- poison launchers
  launcher_poison = 0, launcher_poison_gre_m79 = 0, launcher_poison_slap = 0,
  launcher_poison_m32 = 0, launcher_poison_china = 0, launcher_poison_arbiter = 0, launcher_poison_ms3gl_conversion = 0,


  -- frag underbarrels
  launcher_m203 = HighLauncher, underbarrel_m203_groza = HighLauncher,

  -- shock underbarrels
  underbarrel_electric = ShockLauncher, underbarrel_electric_groza = ShockLauncher,

  -- poison underbarrels
  launcher_poison_contraband = 0, launcher_poison_groza = 0,


  -- standard bows
  west_arrow = Bow, long_arrow = Bow * 2, elastic_arrow = Bow * 2,

  -- explosive bows
  west_arrow_exp = BowExp, long_arrow_exp = BowExp * 2, elastic_arrow_exp = BowExp * 2,

  -- poison bows
  bow_poison_arrow = BowPoison, long_poison_arrow = BowPoison * 2, elastic_arrow_poison = BowPoison * 2,


  -- standard crossbows
  crossbow_arrow = Crossbow, frankish_arrow = Grenade, arblast_arrow = 200, ecp_arrow = Crossbow,

  -- explosive crossbows
  crossbow_arrow_exp = CrossbowExp, frankish_arrow_exp = Grenade * 1.5, arblast_arrow_exp = 300, ecp_arrow_exp = CrossbowExp,

  -- poison crossbows
  crossbow_poison_arrow = CrossbowPoison, frankish_poison_arrow = Grenade * 0.75, arblast_poison_arrow = 100, ecp_arrow_poison = CrossbowPoison,


  -- other
  launcher_rocket = 150, rocket_ray_frag = 37.5
}

-- Throwable stats; cooldown = { throwable = quantity }
Global.CrimDusk.weapons.throwables = {
  [12] = { xmas_snowball = 2 },
  [30] = { laser_watch = 8, wpn_gre_electric = 1, concussion = 2, fir_com = 2, chico_injector = 1, frag_com = 2 },
  [45] = { frag = 1, dada_com = 1, no69 = 2, copr_ability = 1, pocket_ecm_jammer = 1 },
  [60] = { sticky_grenade = 1, dynamite = 1, tag_team = 1 },
  [75] = { molotov = 1, poison_gas_grenade = 1, smoke_screen_grenade = 1 }
}

-- Fire DOT
Global.CrimDusk.weapons.fire_damage = {
  weapon_kacchainsaw_flamethrower = 0.5, weapon_money = 0.5, ammo_dragons_breath = 1, melee_spoon_gold = 0.2,
  ammo_system_low = 0.25, weapon_system = 0.5, ammo_system_high = 0.75,
  ammo_flamethrower_mk2_rare = 0.25, weapon_flamethrower_mk2 = 0.5, ammo_flamethrower_mk2_welldone = 0.75,
  proj_molotov = 1, proj_launcher_incendiary = 0.9, proj_launcher_incendiary_arbiter = 1.7, proj_fire_com = 1.2,
  proj_molotov_groundfire = 1, proj_launcher_incendiary_groundfire = 1, proj_launcher_incendiary_arbiter_groundfire = 1,
  equipment_tripmine_groundfire = 1, enemy_triad_boss_groundfire = 1, enemy_mutator_cloaker_groundfire = 1
}