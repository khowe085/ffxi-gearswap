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
