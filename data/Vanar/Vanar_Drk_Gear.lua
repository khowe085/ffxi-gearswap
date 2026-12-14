function character_user_job_setup()
	-- Options: Override default values
	state.OffenseMode:options('Normal','SomeAcc','Acc','FullAcc','Fodder')
	state.WeaponskillMode:options('Match','Normal','SomeAcc','Acc','FullAcc','Fodder')
	state.HybridMode:options('Normal','DT')
	state.PhysicalDefenseMode:options('PDT', 'PDTReraise')
	state.MagicalDefenseMode:options('MDT', 'MDTReraise')
	state.ResistDefenseMode:options('MEVA')
	state.IdleMode:options('Normal', 'PDT','Refresh','Reraise')
	state.Weapons:options('Foenaria','Montante','Empy','Naegling','Loxotic')
	state.ExtraMeleeMode = M{['description']='Extra Melee Mode','None'}
	state.Passive = M{['description'] = 'Passive Mode','None','MP','Twilight'}
	state.AutoBuffMode = M{['description'] = 'Auto Buff Mode','Off','Auto'}

	ws_buff_list = S{'Catastrophe','Origin','Torcleaver','Cross Reaper','Savage Blade','Insurgency','Entropy','Resolution'}

	-- Additional local binds
	send_command('bind ^` input /ja "Hasso" <me>')
	send_command('bind !` input /ja "Seigan" <me>')
	send_command('bind @` gs c cycle SkillchainMode')

	gear.stp_jse_back = {name="Ankou's Mantle",augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}
	gear.fc_jse_back = {name="Ankou's Mantle",augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}}
	gear.str_wsd_jse_back = {name="Ankou's Mantle",augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}}

	select_default_macro_book()
end

-- Define sets and vars used by this job file.
function init_gear_sets()
	--------------------------------------
	-- Start defining the sets
	--------------------------------------
	-- Precast Sets
	-- Precast sets to enhance JAs
	sets.precast.JA['Diabolic Eye'] = {hands="Fall. Fin. Gaunt. +4"}
	sets.precast.JA['Arcane Circle'] = {feet="Ig. Sollerets +3"}
	sets.precast.JA['Souleater'] = {}
	sets.precast.JA['Weapon Bash'] = {hands="Ig. Gauntlets +3"}
	sets.precast.JA['Nether Void'] = {legs="Heath. Flanchard +3"}
	sets.precast.JA['Blood Weapon'] = {body="Fall. Cuirass +2"}
	sets.precast.JA['Dark Seal'] = {head="Fall. Burgeonet +3"}
	sets.precast.JA['Last Resort'] = {}

	-- Waltz set (chr and vit)
	sets.precast.Waltz = {}

	-- Don't need any special gear for Healing Waltz.
	sets.precast.Waltz['Healing Waltz'] = {}

	sets.precast.Step = {}

	sets.precast.Flourish1 = {}

	-- Fast cast sets for spells

	-- FC 36
	sets.precast.FC = {
		head="Nyame Helm",ear1="Loquac. Earring",ear2="Etiolation Earring",
		body="Fall. Cuirass +2",hands="Nyame Gauntlets",ring1="Prolix Ring",ring2="Naji's Loop",
		back=gear.fc_jse_back,waist="Flume Belt",legs="Enif Cosciales",feet="Odyssean Greaves"}

	-- FC 36; Dark magic casting time -11%
	sets.precast.FC['Dark Magic'] = set_combine(sets.precast.FC, {head="Fall. Burgeonet +3"})

	--sets.precast.FC.Impact = set_combine(sets.precast.FC, {head=empty,body="Twilight Cloak"})

	-- Midcast Sets
	sets.midcast.FastRecast = set_combine(sets.precast.FC, {})

	-- Specific spells

	-- Dark magic skill +86
	sets.midcast['Dark Magic'] = {ammo="Pemphredo Tathlum",
		head="Ig. Burgeonet +3",neck="Aesir Torque",ear1="Alabaster Earring",ear2="Heathen's Earring",
		body="Heath. Cuirass +3",hands="Fall. Fin. Gaunt. +4",ring1="Stikini Ring",ring2="Stikini Ring",
		back=gear.fc_jse_back,waist="Casso Sash",legs="Heath. Flanchard +3",feet="Ig. Sollerets +3"}

	sets.midcast['Enfeebling Magic'] = {ammo="Pemphredo Tathlum",
		head="Heath. Bur. +3",neck="Sanctity Necklace",ear1="Alabaster Earring",ear2="Heathen's Earring",
		body="Ignominy Cuirass +3",hands="Heath. Gauntlets +3",ring1="Stikini Ring",ring2="Stikini Ring",
		back=gear.fc_jse_back,waist="Eschan Stone",legs="Heath. Flanchard +3",feet="Ig. Sollerets +3"}

	-- Dread Spikes scales with max HP; Heath. Cuirass +3 potency +45%
	sets.midcast['Dread Spikes'] = {
		head="Crepuscular Helm",neck="Sanctity Necklace",ear1="Alabaster Earring",ear2="Etiolation Earring",
		body="Heath. Cuirass +3",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="K'ayres Ring",
		back="Trepidity Mantle",waist="Plat. Mog. Belt",legs="Nyame Flanchard",feet="Volte Spats"}

	sets.midcast.Absorb = set_combine(sets.midcast['Dark Magic'], {})
	sets.midcast['Absorb-TP'] = set_combine(sets.midcast.Absorb, {hands="Heath. Gauntlets +3"})

	sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {})

	sets.midcast.Drain = set_combine(sets.midcast['Dark Magic'], {})

	--sets.DrainWeapon = {main="Misanthropy",sub="Alber Strap"}
	--sets.AbsorbWeapon = {main="Liberator",sub="Khonsu",range="Ullr",ammo=empty}
	--sets.DreadWeapon = {main="Crepuscular Scythe",sub="Utu Grip",}

	sets.midcast.Aspir = sets.midcast.Drain

	--sets.midcast.Impact = set_combine(sets.midcast['Dark Magic'], {head=empty,body="Twilight Cloak"})

	sets.midcast.Cure = {}

	sets.Self_Healing = {}
	sets.Cure_Received = {}
	sets.Self_Refresh = {}

	-- Weaponskill sets
	-- Default set for any weaponskill that isn't any more specifically defined
	-- WSD-heavy for single-hit and non-replicating WS, where WSD only lands on the first hit
	sets.precast.WS = {ammo="Coiste Bodhar",
			head="Heath. Bur. +3",neck="Rep. Plat. Medal",ear1="Alabaster Earring",ear2="Moonshade Earring",
			body="Ignominy Cuirass +3",hands="Nyame Gauntlets",ring1="Epaminondas's Ring",ring2="Karieyh Ring",
			back=gear.str_wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Heath. Sollerets +3"}

	sets.precast.WS.SomeAcc = set_combine(sets.precast.WS, {head="Heath. Bur. +3"})
	sets.precast.WS.Acc = set_combine(sets.precast.WS.SomeAcc, {})
	sets.precast.WS.FullAcc = set_combine(sets.precast.WS.Acc, {hands="Heath. Gauntlets +3",legs="Heath. Flanchard +3"})
	sets.precast.WS.Fodder = set_combine(sets.precast.WS, {})

	-- fTP-replicating multi-hit WS: fTP gorget/belt and multi-attack over WSD
	sets.precast.WS.MultiHit = set_combine(sets.precast.WS, {
		head="Heath. Bur. +3",neck="Fotia Gorget",ear2="Brutal Earring",
		body="Nyame Mail",hands="Sulev. Gauntlets +2",waist="Fotia Belt",legs="Ig. Flanchard +4"})
	sets.precast.WS.MultiHit.SomeAcc = set_combine(sets.precast.WS.MultiHit, {ear2="Heathen's Earring"})
	sets.precast.WS.MultiHit.Acc = set_combine(sets.precast.WS.MultiHit.SomeAcc, {})
	sets.precast.WS.MultiHit.FullAcc = set_combine(sets.precast.WS.MultiHit.Acc, {hands="Heath. Gauntlets +3",legs="Heath. Flanchard +3"})
	sets.precast.WS.MultiHit.Fodder = set_combine(sets.precast.WS.MultiHit, {})


	-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
	sets.precast.WS['Catastrophe'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Catastrophe'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
	sets.precast.WS['Catastrophe'].Acc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS['Catastrophe'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
	sets.precast.WS['Catastrophe'].Fodder = set_combine(sets.precast.WS.Fodder, {})

	sets.precast.WS['Origin'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Origin'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
	sets.precast.WS['Origin'].Acc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS['Origin'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
	sets.precast.WS['Origin'].Fodder = set_combine(sets.precast.WS.Fodder, {})

	sets.precast.WS['Torcleaver'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Torcleaver'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
	sets.precast.WS['Torcleaver'].Acc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS['Torcleaver'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
	sets.precast.WS['Torcleaver'].Fodder = set_combine(sets.precast.WS.Fodder, {})

	sets.precast.WS['Cross Reaper'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Cross Reaper'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
	sets.precast.WS['Cross Reaper'].Acc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS['Cross Reaper'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
	sets.precast.WS['Cross Reaper'].Fodder = set_combine(sets.precast.WS.Fodder, {})

	sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Savage Blade'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
	sets.precast.WS['Savage Blade'].Acc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS['Savage Blade'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
	sets.precast.WS['Savage Blade'].Fodder = set_combine(sets.precast.WS.Fodder, {})

	sets.precast.WS['Insurgency'] = set_combine(sets.precast.WS, {})
	sets.precast.WS['Insurgency'].SomeAcc = set_combine(sets.precast.WS.SomeAcc, {})
	sets.precast.WS['Insurgency'].Acc = set_combine(sets.precast.WS.Acc, {})
	sets.precast.WS['Insurgency'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
	sets.precast.WS['Insurgency'].Fodder = set_combine(sets.precast.WS.Fodder, {})

	sets.precast.WS['Entropy'] = set_combine(sets.precast.WS.MultiHit, {})
	sets.precast.WS['Entropy'].SomeAcc = set_combine(sets.precast.WS.MultiHit.SomeAcc, {})
	sets.precast.WS['Entropy'].Acc = set_combine(sets.precast.WS.MultiHit.Acc, {})
	sets.precast.WS['Entropy'].FullAcc = set_combine(sets.precast.WS.MultiHit.FullAcc, {})
	sets.precast.WS['Entropy'].Fodder = set_combine(sets.precast.WS.MultiHit.Fodder, {})

	sets.precast.WS['Resolution'] = set_combine(sets.precast.WS.MultiHit, {})
	sets.precast.WS['Resolution'].SomeAcc = set_combine(sets.precast.WS.MultiHit.SomeAcc, {})
	sets.precast.WS['Resolution'].Acc = set_combine(sets.precast.WS.MultiHit.Acc, {})
	sets.precast.WS['Resolution'].FullAcc = set_combine(sets.precast.WS.MultiHit.FullAcc, {})
	sets.precast.WS['Resolution'].Fodder = set_combine(sets.precast.WS.MultiHit.Fodder, {})

	-- Sets to return to when not performing an action.

	-- Resting sets
	sets.resting = {}

	-- Swap to these on Moonshade using WS if at 3000 TP
	-- sets.MaxTP = {ear1="Bale Earring",ear2="Grit Earring",}
	-- sets.AccMaxTP = {ear1="Heartseeker Earring",ear2="Steelflash Earring"}
	-- sets.AccDayMaxTPWSEars = {ear1="Heartseeker Earring",ear2="Steelflash Earring"}
	-- sets.DayMaxTPWSEars = {ear1="Bale Earring",ear2="Brutal Earring",}
	-- sets.AccDayWSEars = {ear1="Heartseeker Earring",ear2="Steelflash Earring"}
	-- sets.DayWSEars = {ear1="Brutal Earring",ear2="Moonshade Earring",}


	-- Defense sets
	-- DT 51 + Alabaster Earring + Murky Ring
	sets.defense.PDT = {
		head="Nyame Helm",ear1="Alabaster Earring",
		body="Heath. Cuirass +3",hands="Heath. Gauntlets +3",ring1="Murky Ring",
		back=gear.stp_jse_back,waist="Flume Belt",legs="Heath. Flanchard +3",feet="Nyame Sollerets"}

	sets.defense.PDTReraise = set_combine(sets.defense.PDT, {head="Crepuscular Helm",body="Crepuscular Mail"})

	sets.defense.MDT = set_combine(sets.defense.PDT, {ear2="Etiolation Earring"})

	sets.defense.MDTReraise = set_combine(sets.defense.MDT, {head="Crepuscular Helm",body="Crepuscular Mail"})

	sets.defense.MEVA = set_combine(sets.defense.MDT, {body="Nyame Mail",hands="Nyame Gauntlets",legs="Nyame Flanchard"})

	-- Idle sets

	sets.idle = {ammo="Coiste Bodhar", neck="Sibyl Scarf",
		head="Crepuscular Helm",ear1="Alabaster Earring",ear2="Etiolation Earring",
		body="Crepuscular Mail",hands="Sulev. Gauntlets +2",ring1="Murky Ring",ring2="Karieyh Ring",
		back=gear.stp_jse_back,waist="Sailfi Belt +1",feet="Nyame Sollerets"}

	sets.idle.PDT = set_combine(sets.idle, sets.defense.PDT)

	sets.idle.Weak = set_combine(sets.idle, {head="Crepuscular Helm",body="Crepuscular Mail"})

	sets.idle.Reraise = set_combine(sets.idle, {head="Crepuscular Helm",body="Crepuscular Mail"})

	sets.Kiting = {legs="Carmine Cuisses +1"}
	sets.passive.Reraise = {head="Crepuscular Helm",body="Crepuscular Mail"}

	-- Engaged sets
	sets.engaged = {
		main="Foenaria",
		sub="Dilet.'s Grip +1",
		ammo="Coiste Bodhar",
		head="Flam. Zucchetto +2",
		body="Crepuscular Mail",
		hands="Sulev. Gauntlets +2",
		legs="Ig. Flanchard +4",
		feet="Flam. Gambieras +2",
		neck="Asperity Necklace",
		waist="Sailfi Belt +1",
		left_ear="Alabaster Earring",
		right_ear="Brutal Earring",
		left_ring="Murky Ring",
		right_ring="Lehko's Ring",
		back=gear.stp_jse_back,
	}
	
	sets.engaged.SomeAcc = set_combine(sets.engaged, {ear2="Heathen's Earring"})
	sets.engaged.Acc = set_combine(sets.engaged.SomeAcc, {hands="Heath. Gauntlets +3",feet="Heath. Sollerets +3"})
	sets.engaged.FullAcc = set_combine(sets.engaged.Acc, {body="Heath. Cuirass +3",legs="Heath. Flanchard +3"})
	sets.engaged.Fodder = set_combine(sets.engaged, {})

	-- DT 44 + Murky Ring
	local engaged_dt = {head="Nyame Helm",body="Heath. Cuirass +3",hands="Heath. Gauntlets +3",ring1="Murky Ring",legs="Heath. Flanchard +3"}
	sets.engaged.DT = set_combine(sets.engaged, engaged_dt)
	sets.engaged.SomeAcc.DT = set_combine(sets.engaged.SomeAcc, engaged_dt)
	sets.engaged.Acc.DT = set_combine(sets.engaged.Acc, engaged_dt)
	sets.engaged.FullAcc.DT = set_combine(sets.engaged.FullAcc, engaged_dt)
	sets.engaged.Fodder.DT = set_combine(sets.engaged.Fodder, engaged_dt)

	--Extra Special Sets

	sets.buff['Dark Seal'] = {head="Fall. Burgeonet +3"}
	sets.buff['Nether Void'] = {legs="Heath. Flanchard +3"}
	sets.buff.Souleater = {head="Ig. Burgeonet +3"}
	sets.buff.Doom = set_combine(sets.buff.Doom, {})
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {})

	-- Weapons sets
	sets.weapons.Foenaria = {main="Foenaria",sub="Dilet.'s Grip +1"}
	sets.weapons.Empy = {main="Caladbolg",sub="Dilet.'s Grip +1"}
	sets.weapons.Montante = {main="Montante +1",sub="Dilet.'s Grip +1"}
	sets.weapons.Naegling = {main="Naegling"}
	sets.weapons.Loxotic = {main="Loxotic Mace +1"}

	end

-- Select default macro book on initial load or subjob change.

function user_job_lockstyle()
	windower.chat.input('/lockstyleset 003')
end

function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WAR' then
		set_macro_page(2, 15)
	elseif player.sub_job == 'SAM' then
		set_macro_page(3, 15)
	elseif player.sub_job == 'DNC' then
		set_macro_page(4, 15)
	elseif player.sub_job == 'THF' then
		set_macro_page(1, 15)
	else
		set_macro_page(5, 15)
	end
end

AutoWS_List = {
	['Foenaria'] = { { 'Origin', 1000 }, { 'Origin', 1750 }, { 'Origin', 2750 }, { 'Origin', 'AM2' }, { 'Origin', 'AM3' }, { { 'Origin', 'Entropy', 'Origin' }, 1000 } },
	['Empy'] = { { 'Torcleaver', 1000 }, { 'Torcleaver', 1750 }, { 'Torcleaver', 2750 }, { 'Torcleaver', 'AM2' }, { 'Torcleaver', 'AM3' } },
	['Montante'] = { { 'Torcleaver', 1000 }, { 'Torcleaver', 1750 }, { 'Torcleaver', 2750 } },
	['Naegling'] = { { 'Savage Blade', 1000 }, { 'Savage Blade', 1750 }, { 'Savage Blade', 2750 } },
	['Loxotic'] = { { 'Judgment', 1000 }, { 'Judgment', 1750 }, { 'Judgment', 2750 } },
}

--gs c toggle AutoXP; the Auto XP comment in User-Globals.lua says what each field does. Its WS needs the Foenaria weapon set.
AutoXP_Settings = {
	Trusts = 'Default',
	Healer = 'Yoran-Oran (UC)',
	HealerMPP = 10,
	Buffs = 'Auto',
	WS = 'Origin > Entropy > Origin 1000',
	Pull = {'Drain', 'Bio'},
	PullRange = 20,
	Debuffs = {},
	Heal = {'Drain III', 'Drain II'},
	HealHPP = 49,
	HealSeconds = 0,
}

buff_spell_lists = {
	Auto = { --Options for When are: Always, Engaged, Idle, OutOfCombat, Combat
		{Name='Dread Spikes',	Buff='Dread Spikes',	SpellID=277,	When='Always'},
		{Name='Endark II',		Buff='Endark',			SpellID=856,	When='Always'},
		{Name='Absorb-STR',		Buff='STR Boost',		SpellID=266,	When='Combat'},
		{Name='Absorb-ACC',		Buff='Accuracy Boost',	SpellID=242,	When='Combat'},
		{Name='Drain II',		Buff='Max HP Boost',	SpellID=246,	When='Combat'},
	},

	Default = {
		{Name='Dread Spikes',	Buff='Dread Spikes',	SpellID=277,	Reapply=false},
		{Name='Endark II',		Buff='Endark',			SpellID=856,	Reapply=false},
	},
}

--Drains wait for Nether Void, then Dark Seal, each used first when it is ready and its buff is down; one on
--recast is passed over, and with neither to use the drain goes out at once.
local drain_spells = S{'Drain','Drain II','Drain III'}
local drain_abilities = {
	{name='Nether Void', recast=91},
	{name='Dark Seal', recast=89},
}

--The resent drain, which passes untouched until the os.clock() time drain_refire_until.
local drain_refire, drain_refire_until = nil, 0
--The abilities still to use before the drain is resent; other drains are dropped while it is set.
local drain_chain = nil

--A step that gets no aftercast in this many seconds is passed over, and the drain goes out without it.
local drain_chain_timeout = 5

local function drain_chain_send(chain)
	if drain_chain ~= chain then return end
	--Sent before the framework's next_cast, the action would be parked in MiniQueue and lost when the spell clears it.
	local wait = next_cast - os.clock()
	if wait > 0 then
		drain_chain_send:schedule(wait + .05, chain)
		return
	end

	chain.step_id = chain.step_id + 1
	local step_id = chain.step_id
	local ability = chain.abilities[chain.step]
	if not ability then
		drain_chain = nil
		drain_refire, drain_refire_until = chain.name, os.clock() + 1
		windower.chat.input('/ma "'..chain.name..'" '..chain.target)
		return
	end

	windower.chat.input('/ja "'..ability..'" <me>')
	add_tick_delay(drain_chain_timeout)
	local timeout = function()
		if drain_chain == chain and chain.step_id == step_id then
			add_to_chat(122, 'Drain chain: no answer to '..ability..' in '..drain_chain_timeout..' seconds, going on without it.')
			chain.step = chain.step + 1
			drain_chain_send(chain)
		end
	end
	timeout:schedule(drain_chain_timeout)
end

function user_job_filter_precast(spell, spellMap, eventArgs)
	if not drain_spells:contains(spell.english) or spell.test then return end
	--Silenced, the drain would fail after the abilities were spent; under Amnesia the abilities would.
	if buffactive['Silence'] or buffactive['Mute'] or buffactive['Omerta'] then return end
	if buffactive['Amnesia'] or buffactive['Impairment'] then return end

	if os.clock() >= drain_refire_until then drain_refire = nil end
	if drain_refire == spell.english then
		drain_refire = nil
		return
	end
	if drain_chain then
		eventArgs.cancel = true
		return
	end
	--A drain that can't go out would leave the abilities spent on whatever dark magic came next.
	if ((windower.ffxi.get_spell_recasts()[spell.recast_id] or 0) / 60) > 1 then return end
	if actual_cost(spell) > player.mp or silent_check_disable() then return end

	local recasts = windower.ffxi.get_ability_recasts()
	local abilities = {}
	for _, ability in ipairs(drain_abilities) do
		if not buffactive[ability.name] and (recasts[ability.recast] or math.huge) < latency then
			abilities[#abilities + 1] = ability.name
		else
			--Says why an ability is passed over, to find out why Dark Seal is passed over in game. Take it out, with its
			--test in tests/jobs/vanar_drk_spec.lua, once that's known.
			add_to_chat(122, ('Drain chain: passed over %s (recast %s, buff %s).'):format(ability.name,
				tostring(recasts[ability.recast]), buffactive[ability.name] and 'up' or 'down'))
		end
	end
	if #abilities == 0 then return end

	eventArgs.cancel = true
	--Mid-action, the first ability would be refused.
	if midaction() then return end

	drain_chain = {abilities = abilities, step = 1, step_id = 0, name = spell.english, target = spell.target.raw or '<t>'}
	--Scheduled so that this spell's cancel is done before the first ability is sent.
	drain_chain_send:schedule(0, drain_chain)
end

--A failed or refused ability moves the chain on too, so the drain goes out without it.
function user_job_aftercast(spell, spellMap, eventArgs)
	local chain = drain_chain
	if not chain or spell.english ~= chain.abilities[chain.step] then return end
	chain.step = chain.step + 1
	chain.step_id = chain.step_id + 1
	--Scheduled so that default_aftercast has set next_cast before the next step reads it.
	drain_chain_send:schedule(0, drain_chain)
end
