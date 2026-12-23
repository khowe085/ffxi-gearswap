--Place for your settings and custom functions that are meant to affect all of your jobs and characters.
latency = .5
--If this is set to true it will prevent you from casting shadows when you have more up than that spell would generate.
conserveshadows = true
--Display related settings.

--Options for automation.
state.ReEquip 		  		= M(true, 'ReEquip Mode')		 --Set this to false if you don't want to equip your current Weapon set when you aren't wearing any weapons.
state.AutoArts 		  		= M(false, 'AutoArts') 		 --Set this to true to keep up Composure, Arts, Solace and the like automatically.
state.AutoLockstyle	 	    = M(true, 'AutoLockstyle Mode') --Set this to false if you don't want gearswap to automatically lockstyle on load and weapon change.
state.CancelStoneskin 		= M(true, 'Cancel Stone Skin') --Set this to false if you don't want to automatically cancel stoneskin when you're slept.
state.SkipProcWeapons 		= M(false, 'Skip Proc Weapons') --Set this to true to skip Proc weapon sets when cycling Weapons, outside a Proc WeaponSets group.
state.NotifyBuffs	  		= M(false, 'Notify Buffs') 	 --Set this to true if you want to notify your party when you recieve a specific buff/debuff. (List Below)
state.TreasureMode:set('Tag') --Sel-TreasureHunter only defaults THF to Tag; this makes every job start in Tag.
state.AutoWSBuff			= M(true, 'Auto WS Buff') --Set this to false if you don't want a ready WAR/DRK buff used before each weaponskill. Toggle: gs c toggle AutoWSBuff
state.AutoWS				= M{['description']='Auto WS', 'OFF'} --Options are rebuilt from AutoWS_List for the current weapon set; don't call :options() on it.
state.AutoXP				= M(false, 'Auto XP') --Pulls and fights nearby monsters by itself, from the gear file's AutoXP_Settings. Toggle: gs c toggle AutoXP

--[[Binds you may want to change.
	Bind special characters.
	@ = Windows Key
	% = Works only when text bar not up.
	$ = Works only when text bar is up.
	^ = Control Key
	! = Alt Key
	~ = Shift Key
	# = Apps Key
]]
food_lists = {
	Attack = 'Grape Daifuku',
	Oden = 'Oden',
}
state.AutoFoodMode = M{['description'] = 'Auto Food Mode','Off','Attack','Oden'}
trust_lists = {
	Default = {'Yoran-Oran (UC)','Koru-Moru','Qultada','Ulmia','Joachim'},
	Tanks1 = {'Yoran-Oran (UC)','Valaineral','Qultada','Ulmia','Joachim'},
	Tanks2 = {'Yoran-Oran (UC)','Valaineral','Koru-Moru','Ulmia','Qultada'},
	Limbus = {'Yoran-Oran (UC)','Qultada','Ulmia'},
	Totems = {'Brygid','Sakura','Star Sibyl','Moogle','Yoran-Oran (UC)'},
	Oddy1 = {'Valaineral','Kupipi','Koru-Moru','Brygid','Joachim'},
	Oddy2 = {'Rughadjeen','Mihli Aliapoh','Ferreous Coffin', 'King of Hearts','Ulmia'	},
	Oddy3 = {'August','Cherukiki','Arciela II', 'Qultada','Moogle'},
	AutoXp = { 'Cornelia', 'Yoran-Oran (UC)','Koru-Moru' }
}
state.AutoTrustMode = M{['description'] = 'Auto Trust Mode','Off','Default','Tanks1','Limbus','Totems','Oddy1','Oddy2','Oddy3','AutoXp'}


send_command('bind f6 gs c cycle AutoTrustMode') --Cycles through Off and the trust_lists entries, summoning that list's trusts automatically.
send_command('bind f7 gs c set DefenseMode Physical') --Turns your physical defense set on.
send_command('bind ^f7 gs c cycle PhysicalDefenseMode') --Changes your physical defense set.
send_command('bind !f7 gs c set DefenseMode Resist') --Turns your resist defense set on.
send_command('bind ^!f7 gs c cycle ResistDefenseMode') --Changes your resist defense set.
send_command('bind f9 gs c cycle AutoWS') --Cycles auto-ws through OFF and the current weapon's AutoWS_List choices.
send_command('bind ^f9 gs c cycle Weapons') --Cycle through weapons sets.
send_command('bind !f9 gs c toggle UnlockWeapons') --Lets sets change main and sub out of combat; while engaged they stay put.
send_command('bind @f9 gs c cycle RangedMode') --Changes ranged offense settings such as accuracy.
send_command('bind f10 gs c cycle AutoBuffMode') --Automatically keeps certain buffs up, job-dependant.
send_command('bind ^f10 gs c cycle AutoFoodMode') --Turns auto-food mode on and off.
send_command('bind !f10 gs c toggle AutoStunMode') --Turns auto-stun mode off and on.
send_command('bind ^!f10 gs c toggle AutoNukeMode') --Turns auto-nuke mode on and off.
send_command('bind f11 gs c cycle OffenseMode') --Changes offense settings such as accuracy.
send_command('bind ^f11 gs c cycle HybridMode') --Changes defense settings for melee such as PDT.
send_command('bind !f11 gs c cycle ExtraMeleeMode') --Adds another set layered on top of your engaged set.
send_command('bind ^!f11 gs c cycle CastingMode') --Changes your castingmode options such as magic accuracy.
send_command('bind @f11 gs c cycle IdleMode') --Changes your idle mode options such as refresh.
send_command('bind ^@!f11 gs reload') --Reloads gearswap.
send_command('bind f12 gs c toggle Kiting') --Keeps your kiting gear on..
send_command('bind ^f12 gs c set DefenseMode Magical') --Turns your magical defense set on.
send_command('bind !f12 gs c cycle MagicalDefenseMode') --Changes your magical defense set.
send_command('bind ^!f12 gs c reset DefenseMode') --Turns your defensive mode off.
send_command('bind @scrolllock gs c cycle Passive') --Changes offense settings such as accuracy.
send_command('bind pause gs c update user') --Runs a quick check to make sure you have the right gear on and checks variables.
send_command('bind ^@!pause gs org') --Runs organizer.
send_command('bind ^@!backspace gs c buffup') --Buffup macro because buffs are love.

NotifyBuffs = S{'doom','petrification'}

--Auto WS Buff: before a weaponskill in the job file's ws_buff_list, the first ready buff below is used in its
--place and the weaponskill is sent again 1.1 seconds later. One buff per weaponskill, in this order. A job file
--with no ws_buff_list gets no buffs; it sets one as, e.g., ws_buff_list = S{'Savage Blade','Expiacion'}
--recast is the ability's recast id. Berserk and Defender cancel each other, so Berserk waits while Defender is up.
ws_buffs = {
	{name='Last Resort', job='DRK', level=15, recast=87},
	{name='Berserk',     job='WAR', level=15, recast=1, unless='Defender'},
	{name='Warcry',      job='WAR', level=35, recast=2},
	{name='Aggressor',   job='WAR', level=45, recast=4},
}

--The weaponskill being sent again. Set as that send goes out, so only it, and not a press
--spammed before it, is let through untouched; cleared once it gets past Sel's filters.
local ws_buff_refire
--os.clock() time until which other presses of a weaponskill are dropped while its buff and its
--second send are pending. Ability recasts don't update until the server resolves the JA, so
--without this every press in that window would queue another buff and weaponskill.
local ws_buff_lock = 0

local function has_job_ability(job, level)
	if player.main_job == job and (player.main_job_level or 0) >= level then return true end
	return player.sub_job == job and (player.sub_job_level or 0) >= level and not buffactive['SJ Restriction']
end

local function ready_ws_buff()
	local recasts = windower.ffxi.get_ability_recasts()
	for _, ability in ipairs(ws_buffs) do
		if has_job_ability(ability.job, ability.level)
			and not buffactive[ability.name]
			and not (ability.unless and buffactive[ability.unless])
			and recasts[ability.recast] < latency then
			return ability.name
		end
	end
end

--Runs ahead of every other precast filter, so a dropped press never swaps into the weaponskill set.
function user_filter_precast(spell, spellMap, eventArgs)
	--gs test flags spell.test: it only wants the gear, and the TP check would leave nothing but the weapons on.
	if spell.type ~= 'WeaponSkill' or spell.test then return end

	--A lapsed lock means the second send never made it back here, and its token must not wave a much later press through.
	if os.clock() >= ws_buff_lock then ws_buff_refire = nil end
	--Kept until user_precast: Sel's own filters can still hold the second send in MiniQueue and send it once more,
	--and that send needs the token too.
	if ws_buff_refire == spell.english then
		eventArgs.ws_buff_refiring = true
	end

	--Sel doesn't check TP, so a weaponskill macro spammed under 1000 TP would swap into the WS set
	--and cost TP gain until it swapped back.
	if player.tp < 1000 then
		eventArgs.cancel = true
		return
	end

	if not eventArgs.ws_buff_refiring and os.clock() < ws_buff_lock then
		eventArgs.cancel = true
	end
end

--Runs after Sel's own precast filters, so the buff is never used for a weaponskill they would refuse.
function user_precast(spell, spellMap, eventArgs)
	if eventArgs.ws_buff_refiring then
		ws_buff_refire = nil
		return
	end
	if spell.type ~= 'WeaponSkill' or spell.test or not state.AutoWSBuff.value then return end
	if silent_check_amnesia() then return end
	--WAR.lua pops Warcry and re-sends the weaponskill itself under AutoBuffMode; the lock below would drop that re-send.
	if player.main_job == 'WAR' and state.AutoBuffMode.value ~= 'Off' then return end
	if not (ws_buff_list and ws_buff_list:contains(spell.english)) then return end
	--The second send names the original target as typed; one with no raw target (from the game menu) goes off unbuffed.
	if not spell.target.raw then return end

	local ability = ready_ws_buff()
	if not ability then return end

	eventArgs.cancel = true
	ws_buff_lock = os.clock() + 5
	windower.chat.input('/ja "'..ability..'" <me>')

	local ws_name, ws_target = spell.english, spell.target.raw
	local fire_ws = function()
		ws_buff_refire = ws_name
		windower.chat.input('/ws "'..ws_name..'" '..ws_target)
	end
	fire_ws:schedule(1.1)
	add_tick_delay(1.1)
end

function user_aftercast(spell, spellMap, eventArgs)
	--The server refuses an ability for a moment after an engage, a weapon skill or another ability, and an ability
	--the tick sends would go again within a second, over and over until one got through. Two seconds between tries.
	if spell.interrupted and (spell.prefix == '/jobability' or spell.prefix == '/pet') then
		add_tick_delay(2)
	end
	if spell.type == 'WeaponSkill' then
		ws_buff_lock = 0
		ws_buff_refire = nil
	end
end

--Engaged weapon hold: with UnlockWeapons on or Weapons set to None, sets may still swap main and
--sub out of combat, but while engaged the weapons stay put so a mid-fight cast doesn't cost TP.
--It uses Sel's own "Weapons" disable slot, so AspisMode's swap still gets through: Sel frees that
--slot for the ability and calls equip_weaponset() in aftercast, which puts the hold back.
local function sel_locks_weapons()
	return state.Weapons.value ~= 'None' and sets.weapons[state.Weapons.value] and not state.UnlockWeapons.value
end

local function engaged_weapons()
	if state.Weapons.value ~= 'None' and sets.weapons[state.Weapons.value] then
		return sets.weapons[state.Weapons.value]
	end
	--Weapons None names no pair, so hold what's in hand. An empty slot isn't held, or nothing could fill it.
	local held = {}
	for _, slot in ipairs({'main', 'sub'}) do
		if player.equipment[slot] and player.equipment[slot] ~= 'empty' then held[slot] = player.equipment[slot] end
	end
	return held
end

--gs test engaged gets the hold through test_set_locks instead, so the test leaves none behind.
local function hold_engaged_weapons(status)
	if sel_locks_weapons() or gearswap.test_running then return end

	if (status or player.status) == 'Engaged' then
		internal_disable_set(engaged_weapons(), "Weapons")
	elseif disabled_sets["Weapons"] then
		--Not internal_enable_set(), which would flag Sel to call equip_weaponset() again after every action.
		disabled_sets["Weapons"] = nil
		build_internal_disable()
	end
end

local sel_equip_weaponset = equip_weaponset
function equip_weaponset()
	sel_equip_weaponset()
	hold_engaged_weapons()
end
--The job files' check_arts (Composure, Light Arts and the like) also fires under AutoBuffMode and gs c buffup,
--so AutoArts alone doesn't stop it. Off means never. Under Amnesia the ability would be refused, and the tick would
--try it again and again in place of the spells after it.
if check_arts then
	local job_check_arts = check_arts
	function check_arts()
		if not state.AutoArts.value or silent_check_amnesia() then return false end
		return job_check_arts()
	end
end

function user_status_change(newStatus, oldStatus, eventArgs)
	hold_engaged_weapons(newStatus)
end

--Auto XP: gs c toggle AutoXP pulls and fights nearby monsters by itself, from the gear file's AutoXP_Settings:
--	AutoXP_Settings = {
--		Trusts = 'Default',            --The trust_lists entry AutoTrustMode is set to.
--		Healer = 'Yoran-Oran (UC)',    --One of those trusts. Between pulls, under HealerMPP % MP, it's dismissed and called again.
--		HealerMPP = 10,
--		Buffs = 'Tizona',              --The AutoBuffMode option to set.
--		WS = 'Expiacion 1000',         --The AutoWS choice to set, set again after a change to a weapon set that has it.
--		Pull = 'Glutinous Dart',       --A spell or job ability used on the monster, or 'Ranged', or a list of them.
--		PullRange = 20,                --Yalms.
--		Debuffs = {'Dia', 'Slow'},     --Spells and job abilities used on the monster you're fighting.
--		Heal = 'Plenilune Embrace',    --A spell or job ability, or a list of them, used at or under HealHPP % HP for
--		HealHPP = 50,                  --more than HealSeconds.
--		HealSeconds = 5,
--		Mana = {'Aspir II', 'Aspir'},  --Spells and job abilities used while engaged at or under ManaMPP % MP.
--		ManaMPP = 30,
--	}
--Trusts, Healer, Buffs, WS, Debuffs, Heal and Mana can be left out, and one the lists no longer offer is passed over: a trust
--or buff list gone, a WS the weapon set lacks, a Healer off the trust list, a Heal or debuff not set. Turning it off puts
--AutoTrustMode, AutoBuffMode and AutoWS back.
--Idle and out of town, it calls the AutoTrustMode list's missing trusts, going on without one on recast or one it
--can't call, presses F8 for the nearest monster, uses Pull on it when it's unclaimed and within PullRange, and engages
--it once it's claimed. A monster already fighting the party is engaged first. It turns itself off on zoning and on death.
--Engaged, it goes through Debuffs on a monster within PullRange, each once: the first on the list that's ready goes next,
--so one on recast or short of MP holds up none of the rest. One resisted counts as used. One interrupted or refused goes
--again at least 3 seconds later, behind any not tried yet. Pull counts as used on the monster it pulled. Buffs go first,
--and Auto WS waits for a debuff that's ready, except for a skillchain's later steps, which the debuffs wait for.
--A Pull list uses the first one that's ready. A Heal list uses the first one the character can cast and waits on its
--recast or MP, as Heal = {'Drain III', 'Drain II'} does for a dark knight who has unlocked Drain III. Heal goes on
--yourself, or at the monster you're fighting when it can't go on yourself, as Drain can't, ahead of buffs, debuffs and
--weaponskills whenever it's ready. At or under HealHPP no pull goes out while a Heal that goes on yourself can be cast:
--trusts don't heal you between fights. Engaged at or under ManaMPP, Mana comes next after Heal: the first on its list
--that can go now, on yourself or at the monster you're fighting, ahead of buffs, debuffs and weaponskills.
local autoxp = {}

local function autoxp_action(name)
	if name == 'Ranged' then return {command = '/ra', name = name} end
	local spell_id = get_spell_id_by_name(name)
	if spell_id then return {command = '/ma "'..name..'"', name = name, spell = name, id = spell_id} end
	local ability_id = get_ability_id_by_name(name)
	if ability_id then
		local ability = res.job_abilities[ability_id]
		return {command = '/ja "'..name..'"', name = name, ability = name, id = ability_id,
			recast = ability.recast_id, tp = ability.tp_cost or 0}
	end
end

--Pull, Heal and Mana take one name or a list of them.
local function autoxp_names(value)
	return type(value) == 'table' and value or {value}
end

local function autoxp_actions(value)
	local actions = {}
	for _, name in ipairs(autoxp_names(value)) do
		actions[#actions + 1] = autoxp_action(name)
	end
	return actions
end

--One that can't go on yourself, as Drain can't, goes at the monster.
local function autoxp_on_me(action)
	local entry = action.spell and res.spells[action.id] or action.ability and res.job_abilities[action.id]
	return entry ~= nil and entry.targets:contains('Self')
end

--What each kind of ranged weapon fires, by the range_type and ammo_type of Windower's item resources.
local autoxp_ammo_types = {Bow = 'Arrow', Crossbow = 'Bolt', Gun = 'Bullet', Cannon = 'Shell'}

local function autoxp_throwing(item)
	return item ~= nil and res.skills[item.skill] ~= nil and res.skills[item.skill].en == 'Throwing'
end

--A thrown weapon in the range slot (a boomerang) or the ammo slot (shuriken) fires by itself; a bow, crossbow or
--gun needs its own kind of ammo.
local function autoxp_can_shoot()
	local range = res.items:with('en', player.equipment.range)
	local ammo = res.items:with('en', player.equipment.ammo)
	if not range then return autoxp_throwing(ammo) end
	if autoxp_throwing(range) then return true end
	local wanted = autoxp_ammo_types[range.range_type]
	return wanted ~= nil and ammo ~= nil and ammo.ammo_type == wanted
end

local function autoxp_blue_set(job_data, id)
	return job_data ~= nil and job_data.spells ~= nil and table.contains(job_data.spells, id)
end

--Blue magic can only be cast while it's set.
local function autoxp_usable(action)
	if action.ability then return silent_can_ability(action.ability) end
	if not action.spell then return autoxp_can_shoot() end
	if res.spells[action.id].type ~= 'BlueMagic' then return silent_can_cast(action.spell) end
	return (player.main_job_id == 16 and autoxp_blue_set(windower.ffxi.get_mjob_data(), action.id))
		or (player.sub_job_id == 16 and autoxp_blue_set(windower.ffxi.get_sjob_data(), action.id))
end

--Why the action has to wait ('recast' when that's all it waits on), or nil when it can go now.
local function autoxp_wait_reason(action)
	if not autoxp_usable(action) then return "can't be used" end
	if action.spell then
		if buffactive.silence or buffactive.mute or buffactive.Omerta then return 'silenced' end
		if actual_cost(action.id) > player.mp then return 'not enough MP' end
		if windower.ffxi.get_spell_recasts()[action.id] >= spell_latency then return 'recast' end
	elseif action.ability then
		if silent_check_amnesia() then return 'abilities are blocked' end
		if action.tp > player.tp then return 'not enough TP' end
		--Sel caches an ability as usable until the next zone, but level sync can take it away before then.
		local recast = windower.ffxi.get_ability_recasts()[action.recast]
		if not recast then return "can't be used" end
		if recast >= latency then return 'recast' end
	end
end

--Heal, Mana and Debuffs can't take 'Ranged'.
local function autoxp_magic_or_ability(name)
	return type(name) == 'string' and name ~= 'Ranged' and autoxp_action(name)
end

local function autoxp_problem(s)
	if type(s) ~= 'table' then return 'the gear file has no AutoXP_Settings table.' end
	local pulls = autoxp_names(s.Pull)
	if #pulls == 0 then return 'Pull must name a spell, a job ability or Ranged.' end
	local usable = false
	for _, name in ipairs(pulls) do
		local pull = type(name) == 'string' and autoxp_action(name)
		if not pull then return 'Pull must name a spell, a job ability or Ranged.' end
		usable = usable or autoxp_usable(pull)
	end
	if not usable then return "you can't use "..table.concat(pulls, ' or ')..' now.' end
	if type(s.PullRange) ~= 'number' then return 'PullRange must be a number of yalms.' end
	if s.Heal ~= nil then
		for _, name in ipairs(autoxp_names(s.Heal)) do
			if not autoxp_magic_or_ability(name) then return 'Heal must name a spell or a job ability.' end
		end
		if type(s.HealHPP) ~= 'number' or type(s.HealSeconds) ~= 'number' then return 'Heal needs HealHPP and HealSeconds.' end
	end
	if s.Healer ~= nil and type(s.HealerMPP) ~= 'number' then return 'Healer needs HealerMPP.' end
	if s.Mana ~= nil then
		for _, name in ipairs(autoxp_names(s.Mana)) do
			if not autoxp_magic_or_ability(name) then return 'Mana must name a spell or a job ability.' end
		end
		if type(s.ManaMPP) ~= 'number' then return 'Mana needs ManaMPP.' end
	end
	if s.Debuffs ~= nil then
		if type(s.Debuffs) ~= 'table' then return 'Debuffs must be a list of spells and job abilities.' end
		for _, name in ipairs(s.Debuffs) do
			if not autoxp_magic_or_ability(name) then return 'Debuffs: '..tostring(name)..' is no spell or job ability.' end
		end
	end
end

--Sets the mode to the value only while the mode offers it: the lists behind the modes change, and a value they no
--longer hold leaves the mode as it is.
local function autoxp_offer(mode, value)
	if type(value) == 'string' and state[mode]:contains(value) then state[mode]:set(value) end
end

local function autoxp_set_ws()
	autoxp_offer('AutoWS', AutoXP_Settings.WS)
end

local function autoxp_start()
	local s = AutoXP_Settings
	local problem = autoxp_problem(s)
	if problem then
		state.AutoXP:set(false)
		add_to_chat(123, 'Auto XP: '..problem)
		return
	end

	local saved = {}
	for key, mode in pairs({Trusts = 'AutoTrustMode', Buffs = 'AutoBuffMode', WS = 'AutoWS'}) do
		if s[key] ~= nil then saved[mode] = state[mode].value end
	end
	autoxp = {
		saved = saved,
		pulls = autoxp_actions(s.Pull),
		heals = autoxp_actions(s.Heal),
		manas = autoxp_actions(s.Mana),
		debuffs = autoxp_actions(s.Debuffs),
		debuff_at = {},
		healer_id = type(s.Healer) == 'string' and get_spell_id_by_name(s.Healer) or nil,
		retry_at = 0, pull_until = 0, dismiss_at = 0, check_at = 0, heal_at = 0, mana_at = 0, trust_calls = {},
	}
	autoxp.healer_name = autoxp.healer_id and res.spells[autoxp.healer_id].party_name
	autoxp_offer('AutoTrustMode', s.Trusts)
	autoxp_offer('AutoBuffMode', s.Buffs)
	autoxp_set_ws()
end

--A mode's options can change while Auto XP is on (AutoWS's with the weapon set); one no longer offered goes back to its first, Off.
local function autoxp_stop()
	local saved = autoxp.saved
	autoxp = {}
	for name, value in pairs(saved or {}) do
		if state[name]:contains(value) then state[name]:set(value) else state[name]:reset() end
	end
end

--Only autoxp_start, which toggling the mode runs, fills autoxp, so state.AutoXP set any other way does nothing.
local function autoxp_running()
	return state.AutoXP.value and autoxp.pulls ~= nil
end

--While Auto XP runs it calls the trusts itself (user_tick below): Sel's own call goes again on every tick for a trust
--that can't be called, and nothing after it in the tick would run.
local sel_check_trust = check_trust
function check_trust()
	if autoxp_running() then return false end
	return sel_check_trust()
end

local function autoxp_turn_off(reason)
	state.AutoXP:set(false)
	autoxp_stop()
	add_to_chat(122, 'Auto XP is now off: '..reason)
	if state.DisplayMode.value then update_job_states() end
end

--Shown once until the next pull, so a wait that lasts doesn't fill the chat log.
local function autoxp_note(text)
	if text == autoxp.last_note then return end
	autoxp.last_note = text
	add_to_chat(122, 'Auto XP: '..text)
end

--The first of Heal the character can cast. One on recast or short of MP is waited for, not passed over.
local function autoxp_heal()
	for _, heal in ipairs(autoxp.heals) do
		if autoxp_usable(heal) then return heal end
	end
end

--The first on the Pull list that can go now; when none can, why the first that waits on more than its recast does.
local function autoxp_ready_pull()
	local why
	for _, pull in ipairs(autoxp.pulls) do
		local reason = autoxp_wait_reason(pull)
		if not reason then return pull end
		if reason ~= 'recast' and not why then why = pull.name..': '..reason..'.' end
	end
	return nil, why
end

--The first trust of the AutoTrustMode list that's missing and can be called: known, its recast ready and room in
--the party. One on recast waits for a later break between fights. A call that brings no trust in (it can't be called
--here, or no more trusts are allowed) starts no recast, so after two the trust is given up on until it's seen in the
--party again.
local function autoxp_callable_trust()
	local list = trust_lists[state.AutoTrustMode.value]
	if not list then return end
	local room = not windower.ffxi.get_party().p5
	local known, recasts = windower.ffxi.get_spells(), windower.ffxi.get_spell_recasts()
	local callable
	for _, name in ipairs(list) do
		local id = get_spell_id_by_name(name)
		if id and known[id] then
			local calls = autoxp.trust_calls[name] or 0
			if have_trust(res.spells[id].party_name) then
				autoxp.trust_calls[name] = nil
			elseif room and recasts[id] < spell_latency then
				if calls == 2 then
					autoxp.trust_calls[name] = 3
					add_to_chat(122, "Auto XP: can't call "..name..', going on without it.')
				elseif calls < 2 and not callable then
					callable = name
				end
			end
		end
	end
	return callable
end

--Only while the AutoTrustMode list still holds the healer, so it's called again once dismissed.
local function autoxp_low_healer()
	if not autoxp.healer_name or not table.contains(trust_lists[state.AutoTrustMode.value] or {}, AutoXP_Settings.Healer) then return end
	local party = windower.ffxi.get_party()
	for slot = 1, 5 do
		local member = party['p'..slot]
		if member and member.name:lower() == autoxp.healer_name:lower() and member.mpp < AutoXP_Settings.HealerMPP then
			return member
		end
	end
end

--Windower's mob distance is squared.
local function autoxp_in_range(mob)
	return math.sqrt(mob.distance) <= AutoXP_Settings.PullRange
end

local function autoxp_pullable(mob)
	return mob ~= nil and mob.spawn_type == 16 and mob.hpp > 0 and mob.claim_id == 0 and autoxp_in_range(mob)
end

local function autoxp_claimed_by_party(mob)
	if not (mob and mob.spawn_type == 16 and mob.hpp > 0 and mob.claim_id ~= 0 and autoxp_in_range(mob)) then return false end
	local party = windower.ffxi.get_party()
	for slot = 0, 5 do
		local member = party['p'..slot]
		if member and member.mob and member.mob.id == mob.claim_id then return true end
	end
	return false
end

--The monster pulled, once claimed, or one already fighting the party.
local function autoxp_fight_target()
	local pulled = autoxp.pull_id and windower.ffxi.get_mob_by_id(autoxp.pull_id)
	if autoxp_claimed_by_party(pulled) then return pulled end
	local bt = windower.ffxi.get_mob_by_target('bt')
	if autoxp_claimed_by_party(bt) then return bt end
end

--The engage packet and the guard Sel's AutoEngageMode use, so the two never engage over each other.
local function autoxp_engage(mob)
	engaging = os.clock() + 2
	--A monster can come back under the same id, so each engage starts its debuffs over.
	autoxp.debuff_id, autoxp.debuff_at = mob.id, {}
	if mob.id == autoxp.pull_id then autoxp.debuff_at[autoxp.pull_name] = math.huge end
	autoxp.pull_id, autoxp.pull_name, autoxp.pull_until, autoxp.targeted_at = nil, nil, 0, nil
	packets.inject(packets.new('outgoing', 0x1a, {
		['Target'] = mob.id,
		['Target Index'] = mob.index,
		['Category'] = 0x02,
	}))
end

--The monster being fought: <t>, while engaged.
local function autoxp_fought_monster()
	if player.status ~= 'Engaged' then return end
	local mob = windower.ffxi.get_mob_by_target('t')
	if mob and mob.spawn_type == 16 and mob.hpp > 0 and autoxp_in_range(mob) then return mob end
end

--The Heal to use now, when one is due and can go. heal_at spaces out the sends: a Heal that Sel's precast refuses
--starts no recast and no cast delay.
local function autoxp_heal_first()
	if not (autoxp_running() and autoxp.low_since and os.clock() >= autoxp.heal_at
		and os.clock() - autoxp.low_since > AutoXP_Settings.HealSeconds) then return end
	local heal = autoxp_heal()
	if heal and not autoxp_wait_reason(heal) and (autoxp_on_me(heal) or autoxp_fought_monster()) then return heal end
end

--The first of Mana that can go now, while engaged at or under ManaMPP % MP. mana_at spaces out the sends as heal_at does.
local function autoxp_mana_first()
	if not (autoxp_running() and player.status == 'Engaged' and player.mpp <= (AutoXP_Settings.ManaMPP or -1)
		and os.clock() >= autoxp.mana_at) then return end
	for _, mana in ipairs(autoxp.manas) do
		if not autoxp_wait_reason(mana) and (autoxp_on_me(mana) or autoxp_fought_monster()) then return mana end
	end
end

--Set in the Auto WS section below: whether a skillchain step is due, which goes ahead of the debuffs.
local autows_chain_due

--The debuff to use next: of those that can go now, the first on the list not tried yet, then the one refused longest ago.
--Sel's tick can stand still past a refused spell's 3 seconds, so going by the list alone would only ever try that spell.
--debuff_at holds when each can go again on the monster being fought: never, once used.
local function autoxp_next_debuff()
	local mob = autoxp_running() and autoxp_fought_monster()
	if not mob or autows_chain_due() then return end
	if mob.id ~= autoxp.debuff_id then autoxp.debuff_id, autoxp.debuff_at = mob.id, {} end
	local now, next_debuff, next_at = os.clock(), nil, math.huge
	for _, debuff in ipairs(autoxp.debuffs) do
		local at = autoxp.debuff_at[debuff.name] or 0
		if at <= now and at < next_at and not autoxp_wait_reason(debuff) then next_debuff, next_at = debuff, at end
	end
	return next_debuff
end

local function autoxp_use_debuff()
	local debuff = autoxp_next_debuff()
	if not debuff then return false end
	autoxp.debuff_at[debuff.name] = math.huge
	windower.chat.input(debuff.command..' <t>')
	add_tick_delay()
	return true
end

--A refused job ability starts no recast and hardly holds Sel's tick, so debuff_at spaces out its sends. GearSwap gives an
--action the game refuses (too far away, say) to aftercast as interrupted.
function extra_user_aftercast(spell, spellMap, eventArgs)
	if spell.interrupted and autoxp_running() and autoxp.debuff_at[spell.english] then
		autoxp.debuff_at[spell.english] = os.clock() + 3
	end
end

--Sel's tick runs user_tick ahead of the job's tick (its AutoBuffMode buffs) and extra_user_tick after it, so the
--buffs go up ahead of the next pull and of the debuffs.
function user_tick()
	if not autoxp_running() or in_town then return false end

	local heal = autoxp_heal_first()
	if heal then
		windower.chat.input(heal.command..(autoxp_on_me(heal) and ' <me>' or ' <t>'))
		autoxp.heal_at = os.clock() + 3
		add_tick_delay()
		return true
	end

	local mana = autoxp_mana_first()
	if mana then
		windower.chat.input(mana.command..(autoxp_on_me(mana) and ' <me>' or ' <t>'))
		autoxp.mana_at = os.clock() + 3
		add_tick_delay()
		return true
	end

	if player.status ~= 'Idle' then return false end

	if os.clock() >= engaging then
		local mob = autoxp_fight_target()
		if mob then
			autoxp_engage(mob)
			add_tick_delay()
			return true
		end
	end

	--As in Sel's check_trust: no trust can be called with a monster on the party, outside Reives and Domain Invasion.
	if buffactive['Reive Mark'] or buffactive['Elvorseal'] or not in_combat then
		local trust = autoxp_callable_trust()
		if trust then
			autoxp.trust_calls[trust] = (autoxp.trust_calls[trust] or 0) + 1
			windower.chat.input('/ma "'..trust..'" <me>')
			add_tick_delay(1.5)
			return true
		end
	end
	return false
end

function extra_user_tick()
	if not autoxp_running() or in_town then return false end
	if player.status ~= 'Idle' then return autoxp_use_debuff() end
	local now = os.clock()
	if now < engaging then return false end
	if autoxp.low_since then
		--Trusts don't heal you between fights, so only a Heal that goes on you holds the pulls.
		local heal = autoxp_heal()
		if heal and autoxp_on_me(heal) then
			autoxp_note('waiting for HP.')
			return false
		end
	end

	--F8's target is read on a later tick. The job's tick may have cast in between, so Pull is checked again,
	--and a press from before a fight or a long wait is made again.
	local targeted_at = autoxp.targeted_at
	autoxp.targeted_at = nil
	local pull, why = autoxp_ready_pull()
	if targeted_at and now - targeted_at < 5 and pull then
		local mob = windower.ffxi.get_mob_by_target('t')
		if not autoxp_pullable(mob) then
			autoxp_note('F8 picked no unclaimed monster within '..AutoXP_Settings.PullRange..' yalms.')
			autoxp.retry_at = now + 3
			return false
		end
		windower.chat.input(pull.command..' <t>')
		autoxp.pull_id, autoxp.pull_name, autoxp.pull_until, autoxp.last_note = mob.id, pull.name, now + 10, nil
		add_tick_delay()
		return true
	end
	if now < autoxp.retry_at or now < autoxp.pull_until then return false end

	--Dismissed only once it can be called again straight away: trusts can't be called with a monster on the party.
	local healer = autoxp_low_healer()
	if healer then
		if in_combat or now < autoxp.dismiss_at or windower.ffxi.get_spell_recasts()[autoxp.healer_id] >= spell_latency then
			autoxp_note('waiting to dismiss '..healer.name..'.')
			return false
		end
		autoxp_note('dismissing '..healer.name..' at '..healer.mpp..'% MP.')
		--Only the trust's name works here: /refa 2 and /refa p2 do nothing.
		windower.chat.input('/refa '..healer.name)
		autoxp.dismiss_at = now + 10
		add_tick_delay(1)
		return true
	end
	if autoxp_callable_trust() then
		autoxp_note('waiting for trusts.')
		return false
	end
	if not pull then
		if why then autoxp_note(why) end
		return false
	end

	send_command('setkey f8 down;wait .1;setkey f8 up')
	autoxp.targeted_at = now
	add_tick_delay(.5)
	return true
end

--Polled, since Sel's tick, which the Heal timer would otherwise run on, stands still through every action.
windower.raw_register_event('prerender', function()
	if not autoxp_running() or os.clock() < autoxp.check_at then return end
	autoxp.check_at = os.clock() + .25
	local me = windower.ffxi.get_player()
	if not me then return end

	local status = res.statuses[me.status] and res.statuses[me.status].english
	if status == 'Dead' or status == 'Engaged dead' then
		autoxp_turn_off('you died.')
	elseif #autoxp.heals == 0 or me.vitals.hpp > AutoXP_Settings.HealHPP then
		autoxp.low_since = nil
	elseif not autoxp.low_since then
		autoxp.low_since = os.clock()
	end
end)

function user_zone_change(new_id, old_id)
	if state.AutoXP.value then autoxp_turn_off('zoned.') end
end

--Sel wears the idle set when engaged with no target in melee range. gs test engaged has none, so a test gets the
--melee set wherever the target is.
local sel_equip_gear_by_status = equip_gear_by_status
function equip_gear_by_status(playerStatus, petStatus)
	if gearswap.test_running and playerStatus == 'Engaged' and player.hp > 0 then
		equip(get_melee_set(petStatus))
		return
	end
	sel_equip_gear_by_status(playerStatus, petStatus)
end

--Auto WS, as on the rahvin branch: the mode offers OFF plus one option per AutoWS_List entry for the
--current weapon set, labeled with the weaponskill and its TP, as 'Savage Blade 1000'. A gear file sets:
--	AutoWS_List = {
--		Naegling = {{'Savage Blade', 1000}, {'Savage Blade', 1750}, {{'Red Lotus Blade', 'Flat Blade', 'Savage Blade'}, 1000}},
--		Almace   = {{'Chant du Cygne', 'AM3'}},
--	}
--'AM2' or 'AM3' in place of the TP builds that Aftermath level at 2000 or 3000 TP, then uses the
--weaponskill at 1000 while that level, or a higher one, is up. It fires on TP change and twice a second, only while engaged,
--at <t>, and waits two seconds after a send before sending another. Changing weapon set sets it back to OFF,
--or, with Auto XP on, to Auto XP's WS choice when the new set has it.
--A list of weaponskills is a skillchain, labeled 'Red Lotus Blade > Flat Blade > Savage Blade 1000', whose TP is the
--opener's. Once a skillchain window is open on the target that the next weaponskill on the list would complete, by
--anyone's weaponskill or trust's move, that one goes at 1000 TP; otherwise the first goes again as the opener. Short
--of 1000 TP before the last one by more than the character's last melee round gave, Absorb-TP goes first when it can
--be cast; within a round of it, the last one waits for the TP. A step after the opener, and Absorb-TP, go ahead of Auto
--XP's debuffs.
--Kept from Sel's own auto-ws: the melee range check and AutoWSRestore.
local autows_weapon, autows_list_built
local autows_choices = {}
local autows_next = 0
--The TP the character's last melee round gave, told by the TP rise within a second of its melee action; 0 until one
--is seen.
local autows_swing_tp, autows_swing_at = 0, nil

local function autows_label(choice)
	if type(choice[1]) ~= 'table' then return tostring(choice[1])..' '..tostring(choice[2]) end
	if #choice[1] == 0 then return end
	for _, name in ipairs(choice[1]) do
		if type(name) ~= 'string' then return end
	end
	return table.concat(choice[1], ' > ')..' '..tostring(choice[2])
end

--Returns true when it rebuilt, which also sets the mode back to OFF.
local function autows_sync()
	local list = type(AutoWS_List) == 'table' and AutoWS_List or nil
	if autows_weapon == state.Weapons.value and autows_list_built == list then return false end

	autows_weapon = state.Weapons.value
	autows_list_built = list
	autows_choices = {}
	local labels = {'OFF'}
	for _, choice in ipairs(list and list[autows_weapon] or {}) do
		local label = type(choice) == 'table' and choice[1] and choice[2] and autows_label(choice)
		if label then
			if not autows_choices[label] then
				labels[#labels + 1] = label
				autows_choices[label] = choice
			end
		end
	end
	state.AutoWS:options(unpack(labels))
	state.AutoWS:set('OFF')
	return true
end

local function autows_resync()
	if not autows_sync() then return false end
	if autoxp_running() then autoxp_set_ws() end
	return true
end

local function autows_threshold(tp)
	local level = tonumber(tostring(tp):upper():match('^AM([23])$'))
	if not level then return tonumber(tp) end
	for held = level, 3 do
		if buffactive['Aftermath: Lv.'..held] then return 1000 end
	end
	return level * 1000
end

--Sel's restore weaponskills, by ability id, tried ahead of the chosen one when HP or MP runs low.
local autows_restore = {
	{id=47,  name='Sanguine Blade', hpp=41},
	{id=105, name='Catastrophe',    hpp=41},
	{id=109, name='Entropy',        mpp=31},
	{id=171, name='Mystic Boon',    mpp=31},
}

local function autows_pick(choice, tp, in_melee_range)
	if state.AutoWSRestore.value and in_melee_range then
		local available_ws = S(windower.ffxi.get_abilities().weapon_skills)
		for _, ws in ipairs(autows_restore) do
			if available_ws:contains(ws.id) and ((ws.hpp and player.hpp < ws.hpp) or (ws.mpp and player.mpp < ws.mpp)) then
				return ws.name
			end
		end
	end

	local ws_name = tostring(choice[1])
	if not (in_melee_range or data.weaponskills.ranged:contains(ws_name)) then return end

	local threshold = autows_threshold(choice[2])
	if threshold and tp >= threshold then return ws_name end
end

--Skillchains as Windower's Skillchains addon (Ivaar) charts them: for the property on the monster, each property that
--chains with it, and the skillchain that makes with its level.
local autows_chart = {
	Light         = {Light = {'Light', 4}},
	Darkness      = {Darkness = {'Darkness', 4}},
	Gravitation   = {Distortion = {'Darkness', 3}, Fragmentation = {'Fragmentation', 2}},
	Fragmentation = {Fusion = {'Light', 3}, Distortion = {'Distortion', 2}},
	Distortion    = {Gravitation = {'Darkness', 3}, Fusion = {'Fusion', 2}},
	Fusion        = {Fragmentation = {'Light', 3}, Gravitation = {'Gravitation', 2}},
	Compression   = {Transfixion = {'Transfixion', 1}, Detonation = {'Detonation', 1}},
	Liquefaction  = {Impaction = {'Fusion', 2}, Scission = {'Scission', 1}},
	Induration    = {Reverberation = {'Fragmentation', 2}, Compression = {'Compression', 1}, Impaction = {'Impaction', 1}},
	Reverberation = {Induration = {'Induration', 1}, Impaction = {'Impaction', 1}},
	Transfixion   = {Scission = {'Distortion', 2}, Reverberation = {'Reverberation', 1}, Compression = {'Compression', 1}},
	Scission      = {Liquefaction = {'Liquefaction', 1}, Reverberation = {'Reverberation', 1}, Detonation = {'Detonation', 1}},
	Detonation    = {Compression = {'Gravitation', 2}, Scission = {'Scission', 1}},
	Impaction     = {Liquefaction = {'Liquefaction', 1}, Detonation = {'Detonation', 1}},
}

--The add-effect message of a move that closes a skillchain, by the skillchain: from 288 for the damage, from 385 for
--the HP a monster that absorbs the element gets back, and 767 on for the level-4 Radiance and Umbra.
local autows_closings = {[767] = 'Radiance', [768] = 'Umbra', [769] = 'Radiance', [770] = 'Umbra'}
for i, name in ipairs({'Light', 'Darkness', 'Gravitation', 'Fragmentation', 'Distortion', 'Fusion', 'Compression',
		'Liquefaction', 'Induration', 'Reverberation', 'Transfixion', 'Scission', 'Detonation', 'Impaction'}) do
	autows_closings[287 + i], autows_closings[384 + i] = name, name
end

--The messages of a move's damage, which opens a window.
local autows_openings = {[110] = true, [185] = true, [187] = true, [317] = true, [802] = true}

--Each monster's skillchain window: the properties on it, its step, and when it opens and closes. As the Skillchains
--addon times it, a window opens 3 seconds after the move and closes 8 - step seconds after that; a level-4 skillchain,
--or a sixth step, ends the chain.
local autows_windows = {}

local function autows_window(target_id)
	local window = autows_windows[target_id]
	if window and os.clock() < window.closes then return window end
	autows_windows[target_id] = nil
end

local function autows_properties(move)
	local props = {}
	for _, key in ipairs({'skillchain_a', 'skillchain_b', 'skillchain_c'}) do
		if move and move[key] and move[key] ~= '' then props[#props + 1] = move[key] end
	end
	return props
end

--The skillchain that properties make on a window's, with its level, tried in the game's order.
local function autows_chains(window_props, props)
	for _, active in ipairs(window_props) do
		for _, prop in ipairs(props) do
			local made = autows_chart[active] and autows_chart[active][prop]
			if made then return made end
		end
	end
end

--The index of the chain's next weaponskill, for the choice it was counted on, and the step whose weaponskill was sent:
--the chain moves on only once that lands.
local autows_step, autows_step_label, autows_sent = 1, nil, nil

--The character's melee rounds, weaponskills and, in category 11, trusts' and monsters' moves.
windower.raw_register_event('action', function(act)
	if act.category == 1 and act.actor_id == player.id then
		autows_swing_at = os.clock()
		return
	end
	local moves = act.category == 3 and res.weapon_skills or act.category == 11 and res.monster_abilities
	local target = moves and act.targets[1]
	local action = target and target.actions[1]
	if not action then return end
	local props, before, now = autows_properties(moves[act.param]), autows_window(target.id), os.clock()
	local closed_into = action.has_add_effect and autows_closings[action.add_effect_message]
	if closed_into then
		local step = (before and before.step or 1) + 1
		local made = before and autows_chains(before.props, props)
		autows_windows[target.id] = {props = {closed_into}, step = step, opens = now + 3, closes = now + 11 - step,
			closed = step > 5 or not autows_chart[closed_into] or (made ~= nil and made[2] == 4)}
	elseif autows_openings[action.message] and #props > 0 then
		autows_windows[target.id] = {props = props, step = 1, opens = now + 3, closes = now + 10}
	end

	if autows_sent and act.category == 3 and act.actor_id == player.id and (closed_into or autows_openings[action.message]) then
		local choice = autows_choices[state.AutoWS.value]
		local chain = choice and type(choice[1]) == 'table' and choice[1]
		if chain and moves[act.param] and moves[act.param].en == chain[autows_sent] then
			autows_step, autows_sent = autows_sent % #chain + 1, nil
		end
	end
end)

--The step that would continue the skillchain on the target, and its window: the next one Auto WS hasn't used, or else
--the first.
local function autows_continuation(chain, target)
	local window = autows_window(target.id)
	if not window or window.closed then return end
	for _, step in ipairs({autows_step, 1}) do
		local ws = chain[step] and res.weapon_skills:with('en', chain[step])
		if autows_chains(window.props, autows_properties(ws)) then return step, window end
	end
end

autows_chain_due = function()
	local choice = autows_choices[state.AutoWS.value]
	if not (choice and type(choice[1]) == 'table') then return false end
	local target = windower.ffxi.get_mob_by_target('t')
	return target ~= nil and autows_continuation(choice[1], target) ~= nil
end

local function autows_absorb_ready()
	local absorb = autoxp_action('Absorb-TP')
	return absorb and not autoxp_wait_reason(absorb)
end

--For a chain: 'Absorb-TP', or the index of the step to use now and whether it's the opener.
local function autows_chain_pick(choice, tp, target)
	local chain = choice[1]
	local step, window = autows_continuation(chain, target)
	if step then
		if tp < 1000 then
			if step == #chain and step > 1 and tp + autows_swing_tp < 1000 and autows_absorb_ready() then return 'Absorb-TP' end
			return
		end
		if os.clock() >= window.opens then return step end
		return
	end
	local threshold = autows_threshold(choice[2])
	if threshold and tp >= threshold then return 1, true end
end

--The choice Auto WS is set to, once it has caught up with a weapon change (gs c abyred and WeaponSets change weapons
--without a state change) and a change of choice; nil while it's OFF.
local function autows_current_choice()
	if state.AutoWS.value == 'OFF' and not autoxp_running() then return end
	autows_resync()
	local choice = autows_choices[state.AutoWS.value]
	if choice and autows_step_label ~= state.AutoWS.value then
		autows_step, autows_step_label, autows_sent = 1, state.AutoWS.value, nil
	end
	return choice
end

--What Auto WS would use at the target now, its two-second wait and any action still out aside: a weapon skill's name,
--with its step when it's the chain's, or 'Absorb-TP'. nil when it would use nothing.
local function autows_due(choice, tp)
	if autoxp_heal_first() or autoxp_mana_first() then return end
	if player.status ~= 'Engaged' then return end
	if buffactive['Amnesia'] or buffactive['Sleep'] or buffactive['Stun'] or buffactive['Petrification'] or buffactive['Terror'] or buffactive['Charm'] then return end

	local target = windower.ffxi.get_mob_by_target('t')
	if not target or target.hpp == 0 or target.spawn_type ~= 16 then return end
	--Windower's mob distance is squared.
	local distance = math.sqrt(target.distance)
	if distance > (19.7 + target.model_size) then return end
	local in_melee_range = distance < (3.2 + target.model_size)

	if type(choice[1]) == 'table' then
		local chain = choice[1]
		local step, opening = autows_chain_pick(choice, tp, target)
		if step == 'Absorb-TP' then return step end
		if not step or (opening and autoxp_next_debuff()) then return end
		local ws_name
		if opening then
			ws_name = autows_pick({chain[1], choice[2]}, tp, in_melee_range)
		elseif in_melee_range or data.weaponskills.ranged:contains(chain[step]) then
			ws_name = chain[step]
		end
		return ws_name, ws_name == chain[step] and step or nil
	end
	if tp < 1000 or autoxp_next_debuff() then return end
	return autows_pick(choice, tp, in_melee_range)
end

local function autows_try(new_tp)
	if state.AutoWS.value == 'OFF' and not autoxp_running() then return end
	gearswap.refresh_globals()
	local choice = autows_current_choice()
	if not choice then return end
	local now = os.clock()
	if now < autows_next or midaction() then return end
	local action, step = autows_due(choice, new_tp or player.tp)
	if not action then return end

	autows_next = now + 2
	if action == 'Absorb-TP' then
		windower.chat.input('/ma "Absorb-TP" <t>')
		return
	end
	if step then autows_sent = step end
	windower.chat.input('/ws "'..action..'" <t>')
end

--os.clock() time Auto WS has had something ready since, while it has; nil while it has nothing ready.
local autows_ready_since = nil

--Whether AutoBuffMode's spells wait for Auto WS: while it has a weapon skill or Absorb-TP ready, for at most 10
--seconds, so one the game keeps refusing can't hold the buffs for good.
local function autows_holds_buffs()
	local choice = autows_current_choice()
	if not (choice and autows_due(choice, player.tp)) then
		autows_ready_since = nil
		return false
	end
	autows_ready_since = autows_ready_since or os.clock()
	return os.clock() - autows_ready_since < 10
end

windower.raw_register_event('tp change', function(new_tp, old_tp)
	if autows_swing_at and os.clock() - autows_swing_at <= 1 and new_tp > old_tp then
		autows_swing_tp, autows_swing_at = new_tp - old_tp, nil
	end
	autows_try(new_tp)
end)

--A weapon skill can come due while TP stands still: a skillchain window opening between hits, an action that was out
--when TP came ending, or TP at 3000. So Auto WS also tries twice a second.
local autows_poll_at = 0
windower.raw_register_event('prerender', function()
	if os.clock() < autows_poll_at then return end
	autows_poll_at = os.clock() + .5
	if autows_choices[state.AutoWS.value] then autows_try() end
end)

--Sel's tick-driven auto-ws is replaced by the above.
function check_ws()
	return false
end

--Calls fn with the ability recasts whose ids are keys of ids reading as running, for the length of the call.
local function with_recasts_running(ids, fn, ...)
	local get_ability_recasts = windower.ffxi.get_ability_recasts
	windower.ffxi.get_ability_recasts = function()
		local recasts = get_ability_recasts()
		for id in pairs(ids) do recasts[id] = 9999 end
		return recasts
	end
	local ok, result = pcall(fn, ...)
	windower.ffxi.get_ability_recasts = get_ability_recasts
	if not ok then error(result, 0) end
	return result
end

--While Auto WS Buff handles them, a job's tick buffing (job_check_buff under AutoBuffMode) must not use the
--same abilities on its own, since in_combat lingers after a fight and they'd go off nowhere near a weaponskill.
--The job's tick reads ability recasts to decide, so for the length of its call those four read as on recast
--and it moves on to its other buffs. Left alone where Auto WS Buff wouldn't act: no ws_buff_list, or main WAR under AutoBuffMode.
local ws_buff_recast_ids = {}
for _, ability in ipairs(ws_buffs) do ws_buff_recast_ids[ability.recast] = true end
local job_check_buff_wrapped

local function wrap_job_check_buff()
	if not job_check_buff or job_check_buff_wrapped == job_check_buff then return end
	local sel_job_check_buff = job_check_buff
	job_check_buff = function(...)
		--Every job's job_check_buff uses abilities only, which Amnesia refuses.
		if silent_check_amnesia() then return false end
		if not state.AutoWSBuff.value or not ws_buff_list or (player.main_job == 'WAR' and state.AutoBuffMode.value ~= 'Off') then
			return sel_job_check_buff(...)
		end
		return with_recasts_running(ws_buff_recast_ids, sel_job_check_buff, ...)
	end
	job_check_buff_wrapped = job_check_buff
end

--The recast ids of the job abilities fn types through windower.chat.input while it runs.
local function abilities_typed(fn, ...)
	local recast_ids = {}
	local chat = windower.chat
	local input = chat.input
	chat.input = function(text, ...)
		local id = get_ability_id_by_name(text:match('^/ja "(.-)"') or '')
		if id then recast_ids[res.job_abilities[id].recast_id] = true end
		return input(text, ...)
	end
	local ok, err = pcall(fn, ...)
	chat.input = input
	if not ok then error(err, 0) end
	return recast_ids
end

--A job file holds a weapon skill for an ability (Sekkanoki, Warcry, a step) and sends it again a second later, which
--it would hold the same way while that ability hadn't taken: every press and every Auto WS try would start a loop that
--runs until a reload. Sent again within 3 seconds of its last hold, a weapon skill is held only for an ability not yet
--tried on it, the ones tried reading as on recast while the job file decides. Pressed again within 0.9 seconds of a
--hold, before the job file's own second send, it is dropped.
local ws_holds = {}
local job_precast_wrapped

local function wrap_job_precast()
	if not job_precast or job_precast_wrapped == job_precast then return end
	local job_file_precast = job_precast
	job_precast = function(spell, spellMap, eventArgs)
		if spell.type ~= 'WeaponSkill' or spell.test then return job_file_precast(spell, spellMap, eventArgs) end
		local hold = ws_holds[spell.english]
		local since_hold = hold and os.clock() - hold.at
		if since_hold and since_hold < .9 then
			eventArgs.cancel = true
			return
		end
		local tried = since_hold and since_hold < 3 and hold.tried or {}
		local used = abilities_typed(with_recasts_running, tried, job_file_precast, spell, spellMap, eventArgs)
		if eventArgs.cancel and next(used) then
			for id in pairs(used) do tried[id] = true end
			ws_holds[spell.english] = {tried = tried, at = os.clock()}
		else
			ws_holds[spell.english] = nil
		end
	end
	job_precast_wrapped = job_precast
end

--A refused action sets no next_cast, and with latency at .5 add_tick_delay() adds nothing, so a tick that sent the
--ability would send it again the next frame, every frame, until the game stalls. Two seconds between tries instead.
local sel_check_amnesia = check_amnesia
function check_amnesia(spell, spellMap, eventArgs)
	if not sel_check_amnesia(spell, spellMap, eventArgs) then return false end
	add_tick_delay(2)
	return true
end

--Any action a filter cancels sets no next_cast either, so the tick would send it again the next frame for as long as
--the filter cancels it. Half a second between tries, the tick's pace with nothing to do.
local gearswap_cancel_spell = cancel_spell
function cancel_spell(...)
	add_tick_delay(.5)
	return gearswap_cancel_spell(...)
end

--Names in the chat log a line sent more than five times in one second, which only an action sent again every frame
--does: once, until a second passes without it.
local loop_limit = 5
local loop_sends, loop_warned = {}, {}

local function loop_watch(text)
	local now = os.clock()
	local sends = loop_sends[text] or {}
	loop_sends[text] = sends
	while sends[1] and sends[1] <= now - 1 do table.remove(sends, 1) end
	if #sends == 0 then loop_warned[text] = nil end
	sends[#sends + 1] = now
	if #sends > loop_limit and not loop_warned[text] then
		loop_warned[text] = true
		add_to_chat(123, 'Loop warning: '..text..' sent '..#sends..' times in one second.')
	end
end

--GearSwap shares one windower table among the job files it loads, so the loaded job's environment gets its own, with
--chat.input wrapped.
local unwatched_windower, unwatched_chat = windower, windower.chat
windower = setmetatable({chat = setmetatable({input = function(text, ...)
	loop_watch(text)
	return unwatched_chat.input(text, ...)
end}, {__index = unwatched_chat})}, {__index = unwatched_windower})

--Yalms a range-12 spell, as every enemy spell a buff list holds, reaches past the monster's own size.
local enemy_spell_reach = 20.4

local function claimed_by_alliance(mob)
	if mob.claim_id == 0 then return false end
	for _, member in pairs(windower.ffxi.get_party()) do
		if type(member) == 'table' and member.mob and member.mob.id == mob.claim_id then return true end
	end
	return false
end

--Where a buff list spell goes: <me> for one the player can take, or <t> for one only an enemy can take (as
--Absorb-STR), and then only with a living monster targeted that the alliance has claimed (so nothing is pulled)
--and that is in reach. nil when it has nowhere to go.
local function buff_spell_target(spell_id)
	local targets = res.spells[spell_id].targets
	if targets:contains('Self') then return '<me>' end
	if not targets:contains('Enemy') then return end

	local target = windower.ffxi.get_mob_by_target('t')
	if not (target and target.spawn_type == 16 and target.hpp > 0 and claimed_by_alliance(target)) then return end
	--Windower's mob distance is squared.
	if math.sqrt(target.distance) > enemy_spell_reach + target.model_size then return end
	return '<t>'
end

--os.clock() time until which AutoBuffMode casts nothing, so a buff can't land in the middle of a skillchain: 8
--seconds on from each weapon skill or skillchain that lands on a monster the alliance has claimed.
local skillchain_window_until = nil
local skillchain_window_length = 8

--Sel's AutoBuffMode buffing with five more checks: enough MP for the spell, and, for a BLU spell that needs
--Unbridled Learning, that it's ready, so a cast isn't tried that can only fail; a spell only an enemy can
--take goes at the monster targeted, not at the player; and nothing is cast while a skillchain window is open, or while
--Auto WS has a weapon skill ready (for 10 seconds at most).
function check_buff()
	--Asked ahead of the skillchain window's check, so a weapon skill's 10 seconds count from when it came ready.
	local held_for_ws = autows_holds_buffs()
	if skillchain_window_until and os.clock() < skillchain_window_until then return false end
	if held_for_ws then return false end
	if state.AutoBuffMode.value ~= 'Off' and not in_town then
		local spell_recasts = windower.ffxi.get_spell_recasts()
		local buff_list = buff_spell_lists[state.AutoBuffMode.value]

		for i in pairs(buff_list) do
			local buff_spell = buff_list[i]
			local target = buff_spell_target(buff_spell.SpellID)

			if target and not buffactive[buff_spell.Buff]
				and (buff_spell.When == 'Always'
					or (buff_spell.When == 'Combat' and in_combat)
					or (buff_spell.When == 'Engaged' and player.status == 'Engaged')
					or (buff_spell.When == 'Idle' and player.status == 'Idle')
					or (buff_spell.When == 'OutOfCombat' and not in_combat))
				and spell_recasts[buff_spell.SpellID] < spell_latency
				and silent_can_cast(buff_spell.Name)
				and actual_cost(buff_spell.SpellID) <= player.mp
				and not (unbridled_spells and unbridled_ready and unbridled_spells:contains(buff_spell.Name) and not unbridled_ready()) then
				windower.chat.input('/ma "'..buff_spell.Name..'" '..target)
				add_tick_delay()
				return true
			end
		end
	else
		return false
	end
end

--Sel's get_idle_set sends an IdleMode with DT, Tank or EVA in its name to state.NonCombatIdleMode while out of
--combat, but nothing defines that mode, so idle silently falls back to plain sets.idle. This puts the selected
--mode's set back, with the pet and custom-group descent get_idle_set would have done.
local function idle_mode_set()
	if in_combat then return end
	local mode = state.IdleMode.value
	if not (mode:contains('DT') or mode:contains('Tank') or mode:contains('EVA')) then return end

	local mode_set = sets.idle[mode]
	if not mode_set then return end
	if (pet.isvalid or state.Buff.Pet) and mode_set.Pet then
		mode_set = mode_set.Pet
		if pet.status == 'Engaged' and mode_set.Engaged then mode_set = mode_set.Engaged end
	end
	for _, group in ipairs(classes.CustomIdleGroups) do
		if mode_set[group] then mode_set = mode_set[group] end
	end
	return mode_set
end

--The job files add sets.latent_refresh (Fucho-no-Obi and the like) under 51% MP. While Sublimation is charging
--it's left off, as on the rahvin branch: the sets are set aside before the job's idle customization and put
--back after the last one.
local stashed_latent

local function restore_latent()
	if not stashed_latent then return end
	sets.latent_refresh, sets.latent_refresh_grip = stashed_latent[1], stashed_latent[2]
	stashed_latent = nil
end

function user_customize_idle_set(idleSet)
	restore_latent()
	if buffactive['Sublimation: Activated'] then
		stashed_latent = {sets.latent_refresh, sets.latent_refresh_grip}
		sets.latent_refresh, sets.latent_refresh_grip = nil, nil
	end

	local mode_set = idle_mode_set()
	if mode_set then idleSet = set_combine(idleSet, mode_set) end
	return idleSet
end

--With UnlockWeapons on, Sel lays the selected weapon set over the idle set just before this runs.
--sets.weapons.Idle (or its child for the idle mode) goes on over that.
function extra_user_customize_idle_set(idleSet)
	restore_latent()
	if state.UnlockWeapons.value and sets.weapons[state.Weapons.value] and sets.weapons.Idle then
		idleSet = set_combine(idleSet, sets.weapons.Idle[state.IdleMode.value] or sets.weapons.Idle)
	end
	return idleSet
end

--Lockstyle and gs validate 5 seconds after a job change (a file load) or a subjob change, on a timer of its own rather
--than Sel's tick, which other tick work can hold off. Each change restarts the timer, so a subjob change straight after
--a job change runs them once, for the final pair. Sel's own later locks (weapon change, RDM's arts) still go through its tick.
local job_change_token = 0

local function apply_lockstyle()
	if not state.AutoLockstyle.value then return end
	if user_job_lockstyle then
		user_job_lockstyle()
	elseif user_lockstyle then
		user_lockstyle()
	else
		windower.chat.input('/lockstyle on')
	end
	--Sel's load-time lock is still pending in its tick; this stands in for it.
	style_lock = false
	style_delay = os.clock() + 15
end

local function after_job_change(token)
	if token ~= job_change_token then return end
	apply_lockstyle()
	send_command('gs validate')
end

local function queue_after_job_change()
	job_change_token = job_change_token + 1
	after_job_change:schedule(5, job_change_token)
end

--A timer still scheduled when the file unloads (on a job change) would run with the old job's settings.
function user_unload()
	job_change_token = job_change_token + 1
end

--Runs at load and on every subjob change.
function extra_user_setup()
	autows_resync()
	wrap_job_check_buff()
	wrap_job_precast()
	queue_after_job_change()
end

--Sel only skips a weapon set it can't dual wield when the set's name has 'Dual' or 'DW' in it, and the
--rahvin-named sets don't. This goes by the sub instead: a weapon there (not a shield or a grip) means dual wield.
local function is_dual_set(name)
	local set = sets.weapons[name]
	local sub = set and set.sub
	if type(sub) == 'table' then sub = sub.name end
	local id = get_item_id_by_name(sub)
	local item = id and res.items[id]
	return item ~= nil and item.category == 'Weapon' and not item.shield_size and (item.skill or 0) > 0
end

local function skip_dual_sets()
	if can_dual_wield or not is_dual_set(state.Weapons.value) then return end

	local startindex = state.Weapons.index
	repeat
		if cycle_direction == 'backward' then state.Weapons:cycleback() else state.Weapons:cycle() end
	until not is_dual_set(state.Weapons.value) or state.Weapons.index == startindex

	equip_weaponset()
	set_autows(state.Weapons.value)
end

--Sel frees the weapons outright when UnlockWeapons turns on; this runs after it.
function user_state_change(stateField, newValue, oldValue)
	if stateField == 'Unlock Weapons' then
		hold_engaged_weapons()
	elseif stateField == 'Weapons' then
		skip_dual_sets()
		local was = state.AutoWS.value
		if autows_resync() and was ~= 'OFF' and state.AutoWS.value == 'OFF' then add_to_chat(122, 'Auto WS is now OFF.') end
	elseif stateField == 'Auto Weaponskill Mode' and newValue and not state.RngHelper.value then
		state.AutoWSMode:set(false)
		add_to_chat(122, 'Auto Weaponskill Mode only drives RngHelper ranged auto-ws now; melee auto-ws is gs c cycle AutoWS.')
	elseif stateField == 'RngHelper' and not newValue and state.AutoWSMode.value then
		state.AutoWSMode:set(false)
	elseif stateField == 'Auto XP' and newValue ~= oldValue then
		if newValue then autoxp_start() else autoxp_stop() end
	end
end

--Sel's own melee auto-ws is gone in favor of AutoWS above; what's left of it is RngHelper's ranged
--auto-ws, which still runs off AutoWSMode, rangedautows and gs c autows while RngHelper is on.
--AutoWSMode is held off without RngHelper (above), which also keeps Sel's status box from showing its melee auto-ws.
local sel_handle_autows = handle_autows
function handle_autows(cmdParams)
	if state.RngHelper.value then return sel_handle_autows(cmdParams) end
	add_to_chat(122, 'Melee auto-ws is set per weapon in AutoWS_List; cycle it with gs c cycle AutoWS.')
end

--gs c smartws uses the current weapon set's first AutoWS_List weaponskill, in place of Sel's autows_list.
local sel_handle_smartws = handle_smartws
function handle_smartws(cmdParams)
	local choices = type(AutoWS_List) == 'table' and AutoWS_List[state.Weapons.value]
	if choices and choices[1] then autows = choices[1][1] end
	return sel_handle_smartws(cmdParams)
end

--TH_Whitelist, as on the rahvin branch. A job file that sets TH_Whitelist = S{'Dia','Dia II','Stonega'} limits
--Treasure Hunter gear to the listed spells, job abilities and weaponskills, plus any ranged attack, against an
--untagged monster. Engaging no longer locks the TH set on in Tag mode (that lock is what kept precast fast cast
--gear off before the first hit), and an action off the list doesn't count as tagging, since it landed without TH
--gear; neither does a melee swing in Tag mode. Fulltime and SATA still lock it on while engaged. A job file with no
--TH_Whitelist keeps Sel's behavior. A spell wears the set at midcast, so its precast keeps the fast cast gear.
local function th_gated()
	return TH_Whitelist ~= nil and state.TreasureMode.value ~= 'None'
end

local function th_listed(spell)
	return spell.action_type == 'Ranged Attack' or TH_Whitelist:contains(spell.english)
end

local sel_TH_for_first_hit = TH_for_first_hit
function TH_for_first_hit()
	if TH_Whitelist and state.TreasureMode.value == 'Tag' then
		if state.th_gear_is_locked then unlock_TH() end
		return
	end
	return sel_TH_for_first_hit()
end

--The raw action event tags every target of a listed action, including an area spell's.
local sel_th_action_check = th_action_check
function th_action_check(category, param)
	if not TH_Whitelist then return sel_th_action_check(category, param) end
	if category == 2 then return true end

	local resource = (category == 4 and res.spells) or (category == 3 and res.weapon_skills) or ((category == 6 or category == 14) and res.job_abilities)
	local entry = resource and resource[param]
	return entry and TH_Whitelist:contains(entry.en) or false
end

--Sel's TH equips in default_post_precast (weaponskills, abilities) and general_post_midcast (spells) are
--written inline against sets.TreasureHunter, so for an unlisted action it's set empty for the length of the call.
local function without_th_unless_listed(sel_function)
	return function(spell, spellMap, eventArgs)
		if not th_gated() or th_listed(spell) then return sel_function(spell, spellMap, eventArgs) end

		local th_set = sets.TreasureHunter
		sets.TreasureHunter = {}
		local ok, err = pcall(sel_function, spell, spellMap, eventArgs)
		sets.TreasureHunter = th_set
		if not ok then error(err, 0) end
	end
end
default_post_precast = without_th_unless_listed(default_post_precast)
general_post_midcast = without_th_unless_listed(general_post_midcast)

--Sel's aftercast marks the target tagged after any action, so an unlisted one is taken back out.
local sel_default_aftercast = default_aftercast
function default_aftercast(spell, spellMap, eventArgs)
	local target_id = spell.target and spell.target.id
	local was_tagged = target_id and info.tagged_mobs[target_id]
	sel_default_aftercast(spell, spellMap, eventArgs)
	if target_id and th_gated() and not was_tagged and not th_listed(spell) then
		info.tagged_mobs[target_id] = nil
	end
end

--A ranged attack against an untagged monster wears the TH set at precast.
function user_post_precast(spell, spellMap, eventArgs)
	if th_gated() and spell.action_type == 'Ranged Attack' and spell.target.type == 'MONSTER' and not info.tagged_mobs[spell.target.id] then
		equip(sets.TreasureHunter)
	end
end

--gs test (spell.test) wants only the gear. Sel's precast checks can cancel a test and queue the action to cast once
--a recast or a move ends, which the test's silenced input can't stop, so they're skipped for it.
local sel_filter_precast = filter_precast
function filter_precast(spell, spellMap, eventArgs)
	if spell.test then return end
	return sel_filter_precast(spell, spellMap, eventArgs)
end

--gs test set runs none of Sel's hooks, so it lays this over the set, as Sel's handle_actions lays it over each action's gear.
--A weapon set, at any depth under sets.weapons, is tested with its own weapons and no locks.
--seen stops a set that names its own parent from recursing forever.
local function holds_set(parent, set, seen)
	seen[parent] = true
	for _, child in pairs(parent) do
		if type(child) == 'table' and not seen[child] and (child == set or holds_set(child, set, seen)) then return true end
	end
	return false
end

--gs test engaged passes no set, and adds the weapons the engaged hold would keep in hand.
function test_set_locks(set)
	if set and holds_set(sets.weapons, set, {}) then return {} end
	if gearswap.test_running and not sel_locks_weapons() then
		return set_combine(internal_disable, engaged_weapons())
	end
	return internal_disable
end

--Sel's weapon skill walk stops at the weapon skill mode. A gear file that sets get_custom_wsmode = weapon_set_ws_mode
--goes on, in the Normal mode only, to the weapon skill's set named for the current weapon set, such as
--sets.precast.WS['Savage Blade'].Naegbron, when there is one.
function weapon_set_ws_mode(spell, spellMap, ws_mode)
	if ws_mode ~= 'Normal' then return end
	local ws_set = sets.precast.WS[spell.english] or (spellMap and sets.precast.WS[spellMap]) or sets.precast.WS
	if ws_set[state.Weapons.value] then return state.Weapons.value end
end

--Magic burst detection, ported from the rahvin branch. A skillchain on a monster within 21 yalms, closed by anyone,
--opens an eight-second window on that monster for the elements the chain made. A nuke (Sel's is_nuke: elemental
--magic, BLU magical spells, elemental ninjutsu and the like) cast at it inside the window, of one of those elements,
--wears Sel's burst sets (MagicBurst, HelixBurst, the Resistant and RecoverBurst variants) as if MagicBurstMode were
--Single for that one cast. A weaponskill landing on that monster closes the window. MagicBurstMode still works by hand.
local skillchain_elements = {
	Light = {'Light', 'Lightning', 'Wind', 'Fire'}, Darkness = {'Dark', 'Ice', 'Water', 'Earth'},
	Gravitation = {'Dark', 'Earth'}, Fragmentation = {'Lightning', 'Wind'}, Distortion = {'Ice', 'Water'},
	Fusion = {'Light', 'Fire'}, Compression = {'Dark'}, Liquefaction = {'Fire'}, Induration = {'Ice'},
	Reverberation = {'Water'}, Transfixion = {'Light'}, Scission = {'Earth'}, Detonation = {'Wind'},
	Impaction = {'Lightning'},
}
--Add-effect message ids that report a skillchain: 288-301 chain damage and 385-398 chain healing, both in this
--order, then 767-770 Radiance and Umbra.
local skillchain_order = {'Light', 'Darkness', 'Gravitation', 'Fragmentation', 'Distortion', 'Fusion', 'Compression',
	'Liquefaction', 'Induration', 'Reverberation', 'Transfixion', 'Scission', 'Detonation', 'Impaction'}
local skillchain_by_message = {[767] = 'Light', [768] = 'Darkness', [769] = 'Light', [770] = 'Darkness'}
for i, name in ipairs(skillchain_order) do
	skillchain_by_message[287 + i] = name
	skillchain_by_message[384 + i] = name
end

local burst_target_id, burst_time, burst_elements = 0, 0, {}

windower.raw_register_event('action', function(act)
	if not act or (act.category ~= 3 and act.category ~= 4) then return end
	local target = act.targets and act.targets[1]
	local action = target and target.actions and target.actions[1]
	if not action then return end

	local chain = skillchain_by_message[action.add_effect_message]
	if act.category == 3 and act.param ~= 0 then
		local mob = windower.ffxi.get_mob_by_id(target.id)
		if mob and mob.spawn_type == 16 and claimed_by_alliance(mob) then
			skillchain_window_until = os.clock() + skillchain_window_length
		end
	end

	if chain then
		local mob = windower.ffxi.get_mob_by_id(target.id)
		if mob and mob.spawn_type == 16 and math.sqrt(mob.distance) < 21 then
			burst_target_id, burst_time, burst_elements = mob.id, os.clock(), {}
			for _, element in ipairs(skillchain_elements[chain]) do burst_elements[element] = true end
		end
	elseif act.category == 3 and act.param ~= 0 and target.id == burst_target_id then
		burst_target_id, burst_time, burst_elements = 0, 0, {}
	end
end)

local function is_burst(spell, spellMap)
	--Blue magic can only magic burst under Burst Affinity.
	if spell.skill == 'Blue Magic' and not buffactive['Burst Affinity'] then return false end
	return spell.target and spell.target.id == burst_target_id and os.clock() - burst_time < 8
		and burst_elements[spell.element] and is_nuke(spell, spellMap)
end

--Set at the first midcast hook and put back at the last, so every midcast stage, the job file's included, sees it.
local burst_forced = false

function user_midcast(spell, spellMap, eventArgs)
	--A midcast cancelled after this hook never reaches extra_user_post_midcast, so a forced Single is undone here.
	if burst_forced and state.MagicBurstMode.value == 'Single' then state.MagicBurstMode:set('Off') end
	burst_forced = false
	if spell.action_type == 'Magic' and state.MagicBurstMode.value == 'Off' and is_burst(spell, spellMap) then
		state.MagicBurstMode:set('Single')
		burst_forced = true
		add_to_chat(122, '['..spell.english..'] Burst Detected!')
	end
end

function extra_user_post_midcast(spell, spellMap, eventArgs)
	if burst_forced then
		state.MagicBurstMode:set('Off')
		burst_forced = false
	end
end