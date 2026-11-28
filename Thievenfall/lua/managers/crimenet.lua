local FileIdent = "CrimeNetManager"

local function ValidHeistTable()
  local permadeath = CrimDusk.IsPermadeath()

  local heist_chain = "heist_chain" .. permadeath
  local HeistsPlayed = #Global.CrimDusk.data["heist_chain" .. permadeath]
  if Global.CrimDusk.data[heist_chain][HeistsPlayed] == "vit" then CrimDusk.SoftReset() end

  local ValidHeists = {}
  for _, heist in ipairs(Global.CrimDusk.custom_campaign_base) do ValidHeists[heist] = true end

  -- Add mini-campaigns into pool
  local CampaignData = Global.CrimDusk.mini_campaign_data
  for campaign, _ in pairs(Global.CrimDusk.mini_campaigns) do
    local heist = Global.CrimDusk.mini_campaigns[campaign][Global.CrimDusk.data[campaign .. permadeath]]
    if heist then ValidHeists[heist] = true end
  end

  -- Are friends captured?
  local BainCaptured = false
  local VladCaptured = false
  local AlmirCaptured = false
  local LockeBetrayed = false
  local DentistHeists, DentistSkips = 0, 0

  for _, heist in ipairs(Global.CrimDusk.data["heist_chain" .. permadeath]) do
    if heist == "cd_reservoir" and not Global.CrimDusk.data["bain_freed" .. permadeath] then BainCaptured = true
    elseif heist == "chas" and not Global.CrimDusk.data["vlad_freed" .. permadeath] then VladCaptured = true
    elseif heist == "bex" and not Global.CrimDusk.data["almir_freed" .. permadeath] then AlmirCaptured = true
    elseif Global.CrimDusk.mini_campaign_data.dentist[heist] then DentistHeists = DentistHeists + 1
    elseif heist == "wwh" then LockeBetrayed = true
    end
  end

  for _, heist in ipairs(Global.CrimDusk.data["heists_skipped" .. permadeath]) do
    if Global.CrimDusk.mini_campaign_data.dentist[heist] then DentistSkips = DentistSkips + 1 end
  end

  if BainCaptured then -- Add end-game heists if Bain is captured
    for heist, _ in pairs(CampaignData.bain_captured) do ValidHeists[heist] = true end
  end

  -- Add Golden Grin if all other Dentist heists completed
  local NoDentistFail = Global.CrimDusk.data["dentist_heists" .. permadeath] == DentistHeists
  if NoDentistFail and DentistHeists + DentistSkips == 5 then ValidHeists.kenaz = true end

  -- Add Cook Off if Hector dead
  if Global.CrimDusk.data["hector_dead" .. permadeath] then ValidHeists.rat = true end

  -- Set up heist list
  for heist, _ in pairs(ValidHeists) do
    local LockeHeist = CampaignData.silk_road[heist] or CampaignData.city_of_gold[heist] or CampaignData.texas_heat[heist]

    -- Remove Hector heists if he's dead
    if Global.CrimDusk.data["hector_dead" .. permadeath] and CampaignData.hector_dead[heist] then
      ValidHeists[heist] = nil

    -- Remove friend heists if captured
    elseif BainCaptured and not CampaignData.bain_captured[heist] and not LockeHeist then
      ValidHeists[heist] = nil

    elseif VladCaptured and CampaignData.vlad_captured[heist] then
      ValidHeists[heist] = nil

    elseif AlmirCaptured and CampaignData.almir_captured[heist] then
      ValidHeists[heist] = nil

    -- Remove early Locke heists if he has betrayed us
    elseif LockeBetrayed and (heist == "pbr" or heist == "pbr2" or heist == "run") then
      ValidHeists[heist] = nil

    -- Remove Locke mini-campaigns if he has betrayed us and Bain hasn't been kidnapped yet
    elseif LockeBetrayed and not BainCaptured and not Global.CrimDusk.data["bain_freed" .. permadeath] and LockeHeist then
      ValidHeists[heist] = nil

    -- Remove Border Crossing if Bain hasn't been freed yet
    elseif heist == "mex" and not Global.CrimDusk.data["bain_freed" .. permadeath] then
      ValidHeists[heist] = nil

    -- Remove Dentist heists if Bain freed or you failed one
    elseif CampaignData.dentist[heist] and (Global.CrimDusk.data["bain_freed" .. permadeath] or Global.CrimDusk.data["dentist_heists" .. permadeath] ~= DentistHeists) then
      ValidHeists[heist] = nil

    -- Remove out of place Locke heists if Bain has been freed
    elseif (heist == "pbr" or heist == "pbr2" or heist == "wwh" or heist == "des") and Global.CrimDusk.data["bain_freed" .. permadeath] then
      ValidHeists[heist] = nil

    -- Remove San Martin if no Rust
    elseif heist == "bex" and not Global.CrimDusk.data.rust_recruited then
      ValidHeists[heist] = nil
    end
  end

  -- Add event heists
  ValidHeists.haunted = true
  ValidHeists.nail = true
  ValidHeists.help = true
  ValidHeists.hvh = true

  -- Remove played & skipped heists
  for _, heist in ipairs(Global.CrimDusk.data[heist_chain]) do ValidHeists[heist] = nil end
  for _, heist in ipairs(Global.CrimDusk.data["heists_skipped" .. permadeath]) do ValidHeists[heist] = nil end

  -- Check DLC ownership
  for heist, dlc in pairs(Global.CrimDusk.heist_dlc) do
    if not managers.dlc:is_dlc_unlocked(dlc) then ValidHeists[heist] = nil end
  end -- Having all heist DLCs is highly recommended, otherwise campaigns will be a bit lacking!!

  -- White House is always last
  if not next(ValidHeists) then ValidHeists.vit = true end

  return ValidHeists
end

Hooks:OverrideFunction(CrimeNetManager, "_get_jobs_by_jc", function(self)
  local t = {}
  local ValidHeists = ValidHeistTable()

  for _, job_id in ipairs(tweak_data.narrative:get_jobs_index()) do
    local is_not_wrapped = not tweak_data.narrative.jobs[job_id].wrapped_to_job
    local dlc = tweak_data.narrative:job_data(job_id).dlc
    local is_not_dlc_or_got = not dlc or managers.dlc:is_dlc_unlocked(dlc)
    local pass_all_tests = is_not_wrapped and is_not_dlc_or_got

    if CrimDusk.IsPermadeath() ~= "_perma" and Global.CrimDusk.data.heists_won < #Global.CrimDusk.campaign then
      pass_all_tests = pass_all_tests and job_id == Global.CrimDusk.campaign[Global.CrimDusk.data.heists_won + 1]
    else pass_all_tests = pass_all_tests and ValidHeists[job_id] end

    if pass_all_tests then
      local job_data = tweak_data.narrative:job_data(job_id)
      local difficulty_id = CrimDusk.DiffScale()
      local difficulty = tweak_data:index_to_difficulty(difficulty_id)

      t[10] = t[10] or {}
      table.insert(t[10], {
        job_id = job_id,
        difficulty_id = difficulty_id,
        difficulty = difficulty,
        marker_dot_color = job_data.marker_dot_color or nil,
        color_lerp = job_data.color_lerp or nil,
        one_down = CrimDusk.IsPermadeath() == "_perma" and 1 or nil
      })
    end
  end

  return t
end)

Hooks:OverrideFunction(CrimeNetManager, "_setup", function(self)
  self._presets = {}

  local jcs = tweak_data.narrative:get_jcs_from_stars(10)
  local no_jcs = #jcs
  local jobs_by_jc = self:_get_jobs_by_jc()
  local no_picks = self:_number_of_jobs(jcs, jobs_by_jc)
  local j = 0
  local tests = 0

  while j < no_picks do
    for i = 1, no_jcs do
      if not jobs_by_jc[jcs[i]] then
      elseif #jobs_by_jc[jcs[i]] == 0 then
      else local job_data
        job_data = table.remove(jobs_by_jc[jcs[i]], math.random(#jobs_by_jc[jcs[i]]))

        local job_tweak = tweak_data.narrative:job_data(job_data.job_id)
        local chance_multiplier = job_tweak and job_tweak.spawn_chance_multiplier or 1
        job_data.chance = 1 * chance_multiplier

        table.insert(self._presets, job_data)

        j = j + 1
        break
      end
    end

    tests = tests + 1
    if no_picks <= tests then break end
  end
end)

local HeistsGenerated = {}
local disabled_contacts = { "wip", "tests", "escape", "skirmish" }

Hooks:OverrideFunction(CrimeNetManager, "activate_job", function(self)
  if CrimDusk.IsPermadeath() ~= "_perma" and Global.CrimDusk.data.heists_won < #Global.CrimDusk.campaign then
    if Global.CrimDusk.data.heists_won + 1 == Global.CrimDusk.HeistIndex.PointBreak then managers.crimenet:set_getting_hacked(0.5) -- full duration = 42.16
    -- Beneath The Mountain; wanted this to trigger the full Locke hack, but the audio doesn't seem to play.

    elseif Global.CrimDusk.data.heists_won == Global.CrimDusk.HeistIndex.Reservoir then managers.crimenet:set_getting_hacked(0.5) end
    -- Reservoir Dogs; feels thematic.

    self._active_jobs[1] = { added = false, active_timer = self._active_job_time }
  return end

  math.randomseed(os.time() % math.floor(os.clock() * 1000000))
  math.random() -- *seems* to make the rng more varied??

  local HeistsGenerated = Global.CrimDusk.data["next_heists" .. CrimDusk.IsPermadeath()]
  if not HeistsGenerated[1] then
    local NewHeists = {}

    for i = 1, math.min(math.random(3), #self._presets) do
      if NewHeists[1] == "cd_reservoir" then break end

      while true do
        local heist = math.random(#self._presets)
        if math.random() <= self._presets[heist].chance then
          CrimDusk.Log(FileIdent, "Selected " .. self._presets[heist].job_id, true)

          -- Reservoir Dogs is a special case; should be the only heist if selected
          if self._presets[heist].job_id == "cd_reservoir" then NewHeists = { "cd_reservoir" } break end

          -- Regular heists
          local contact = tweak_data.narrative.jobs[self._presets[heist].job_id].contact
          if not self._active_jobs[heist] and not table.contains(disabled_contacts, contact) then
            table.insert(NewHeists, self._presets[heist].job_id)
          break end
        end

        CrimDusk.Log(FileIdent, self._presets[heist].job_id .. " failed roll (" .. 100 * self._presets[heist].chance .. "% to be selected), rolling again", true)
      end
    end

    Global.CrimDusk.data["next_heists" .. CrimDusk.IsPermadeath()] = NewHeists
    HeistsGenerated = NewHeists
    CrimDusk:WriteSave(FileIdent, "Heists generated!")
  end

  for i = 1, #HeistsGenerated do
    for index, data in ipairs(self._presets) do
      if data.job_id == HeistsGenerated[i] then
        if HeistsGenerated[i] == "cd_reservoir" then managers.crimenet:set_getting_hacked(0.5) end
        self._active_jobs[index] = { added = false, active_timer = self._active_job_time }
      break end
    end
  end

end)

function CrimeNetSidebarGui:clbk_setup_weekly_holdout()
  local CurrentWeek = math.floor((os.time() + 259200) / 604800)
  local jobs = { "skm_mus", "skm_red2", "skm_run", "skm_watchdogs_stage2", "skm_cas", "skm_big2", "skm_mallcrasher", "skm_arena" }

  -- Setup modifiers
  if NetworkHelper:IsHost() then
    Global.skirmish_manager.active_weekly.modifiers = {}

    -- Choose 1 to 7 modifiers
    local ModCount = math.random(1, 7)

    local WeeklyMods = {}
    for i = 1, 9 do
      if i >= 7 then i = i + 1 end
      if i < 10 then i = "0" .. i end
      table.insert(WeeklyMods, "wsm" .. i)
    end

    for i = 1, ModCount do -- Add random modifiers to active list
      local WeeklyModIndex = math.random(#WeeklyMods)
      table.insert(Global.skirmish_manager.active_weekly.modifiers, WeeklyMods[WeeklyModIndex])
      table.remove(WeeklyMods, WeeklyModIndex)
    end
  end

  local job_data = { difficulty = "normal", weekly_skirmish = true, job_id = jobs[(CurrentWeek % #jobs) + 1] }
  MenuCallbackHandler:start_job(job_data)
  if Global.game_settings.single_player then MenuCallbackHandler:start_the_game() end
end