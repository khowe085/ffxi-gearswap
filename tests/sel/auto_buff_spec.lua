local autoy = require('autoy')

-- Autoy as a red mage, with AutoBuffMode set to the list given. data/RDM.lua's Auto list is Refresh III, Haste II,
-- Aurorastorm while idle, then Reraise; AutoMage starts Phalanx II, Haste II, Refresh III, Refresh III, Gain-INT.
local function boot(list, options)
    local gs = autoy.boot(options)
    gs:console('gs c set AutoBuffMode ' .. list)
    gs:traffic()
    return gs
end

local function on_me(name)
    return {action = name, target = 'Autoy'}
end

describe('AutoBuffMode, User-Globals.lua\'s check_buff on Sel\'s tick', function()
    it('casts the first spell of the list whose buff is down, on Autoy', function()
        local gs = boot('Auto')
        gs:play(1)
        assert.same({on_me('Refresh III')}, gs:action_entries())
    end)

    it('goes on to the next spell while the first one\'s buff is up', function()
        local gs = boot('Auto', {buffs = {'Refresh'}})
        gs:play(1)
        assert.same({on_me('Haste II')}, gs:action_entries())
    end)

    it('goes on to the next spell while the first is on recast', function()
        local gs = boot('Auto')
        gs.game:start_spell_recast('Refresh III', 30)
        gs:play(1)
        assert.same({on_me('Haste II')}, gs:action_entries())
    end)

    it('goes on past spells it hasn\'t the MP for', function()
        local gs = boot('AutoMage', {buffs = {'Phalanx'}})
        gs.game.player.vitals.mp = 50
        gs:play(1)
        assert.same({on_me('Gain-INT')}, gs:action_entries())
    end)

    it('goes on past a spell the job can\'t cast: Aurorastorm with no scholar sub', function()
        local gs = boot('Auto', {buffs = {'Refresh', 'Haste'}})
        gs:play(1)
        assert.same({on_me('Reraise')}, gs:action_entries())
    end)

    it('casts a spell meant for Idle while idle', function()
        local gs = boot('Auto', {sub_job = 'SCH', buffs = {'Refresh', 'Haste', 'Reraise'}})
        gs:play(1)
        assert.same({on_me('Aurorastorm')}, gs:action_entries())
    end)

    it('leaves a spell meant for Idle while engaged', function()
        local gs = boot('Auto', {sub_job = 'SCH', buffs = {'Refresh', 'Haste', 'Reraise'}})
        gs:engage()
        gs:traffic()
        gs:play(3)
        assert.same({}, gs:action_entries())
    end)

    it('casts nothing once every buff it can give is up', function()
        local gs = boot('Auto', {buffs = {'Refresh', 'Haste', 'Reraise'}})
        gs:play(3)
        assert.same({}, gs:action_entries())
    end)

    it('casts nothing while Off', function()
        local gs = boot('Auto')
        gs:console('gs c set AutoBuffMode Off')
        gs:play(3)
        assert.same({}, gs:action_entries())
    end)

    -- Refresh III's cast time is 5 seconds; Sel waits a quarter of that and 3 seconds more from the precast, and
    -- 2.4 seconds from the end of a spell (2.9 less its latency, which a boot sets to half a second), then a tenth of
    -- a second on top of either, before its tick acts again.
    it('waits a quarter of a spell\'s cast time and 3 seconds before the next, however soon the spell ends', function()
        local gs = boot('Auto')
        local cast = gs:play_until_action(2)
        assert.same({on_me('Refresh III')}, gs:action_entries())
        gs:play(0.5)
        gs:finish_action()
        gs:gain_buff('Refresh')
        local next_cast = gs:play_until_action(6)
        assert.same({on_me('Haste II')}, gs:action_entries())
        assert.near(4.4, next_cast - cast, 0.05)
    end)

    it('waits 2.4 seconds after a spell that ends later than that', function()
        local gs = boot('Auto')
        local cast = gs:play_until_action(2)
        gs:traffic()
        gs:play(4)
        gs:finish_action()
        gs:gain_buff('Refresh')
        local next_cast = gs:play_until_action(6)
        assert.same({on_me('Haste II')}, gs:action_entries())
        assert.near(6.55, next_cast - cast, 0.11)
    end)

    it('casts nothing in town', function()
        local gs = boot('Auto', {zone = 230})
        gs:play(3)
        assert.same({}, gs:action_entries())
    end)
end)

describe('AutoBuffMode in a skillchain window', function()
    -- A weapon skill (category 3) by the actor given, landing on the Apex Toad, with the skillchain the add effect
    -- message names, if one.
    local function weapon_skill_lands(gs, actor_id, add_effect_message)
        gs:send_action_packet({actor_id = actor_id, category = 3, param = 42,
            targets = {{id = gs.game.monster.id, actions = {{message = 185, param = 500, reaction = 0, animation = 0,
                effect = 0, stagger = 0, add_effect_message = add_effect_message or 0, add_effect_param = 0}}}}})
    end

    local function claimed(gs)
        local pal = gs.game:add_party_member()
        gs.game.monster.claim_id = pal.id
        return pal
    end

    it('holds its spells for 8 seconds after a party member\'s weapon skill lands on a monster the party claimed', function()
        local gs = boot('Auto')
        local pal = claimed(gs)
        weapon_skill_lands(gs, pal.id)
        gs:play(7.5)
        assert.same({}, gs:action_entries())
        gs:play(1)
        assert.same({on_me('Refresh III')}, gs:action_entries())
    end)

    it('holds them 8 seconds more from a skillchain', function()
        local gs = boot('Auto')
        local pal = claimed(gs)
        weapon_skill_lands(gs, pal.id)
        gs:play(5)
        weapon_skill_lands(gs, gs.game.player.id, 288)
        gs:play(7.5)
        assert.same({}, gs:action_entries())
    end)

    it('casts as usual after a weapon skill on a monster no one in the party claimed', function()
        local gs = boot('Auto')
        local stranger = gs.game:add_party_member({in_party = false})
        gs.game.monster.claim_id = stranger.id
        weapon_skill_lands(gs, stranger.id)
        gs:play(1)
        assert.same({on_me('Refresh III')}, gs:action_entries())
    end)
end)

describe('AutoBuffMode while Auto WS has a weapon skill ready', function()
    -- Autoy engaged with Naegling, AutoBuffMode Auto and Auto WS on Savage Blade 1000 (Auto WS Buff off), reaching
    -- 1000 TP while Refresh III, the list's first spell, is still out.
    -- Returns the session and the time Refresh III went out.
    local function ready_mid_cast()
        local gs = autoy.boot({user = function(user) user.state.AutoWSBuff:set(false) end})
        gs:console('gs c set Weapons Naegling')
        gs:engage()
        gs:console('gs c set AutoWS Savage Blade 1000')
        gs:console('gs c set AutoBuffMode Auto')
        gs:traffic()
        local cast = gs:play_until_action(2)
        gs:traffic()
        gs:set_tp(1000)
        return gs, cast
    end

    -- Savage Blade is refused each time it's sent, so it stays ready.
    local function refuse_savage_blade(gs)
        gs.user.user_filter_precast = function(spell, spellMap, eventArgs)
            if spell.english == 'Savage Blade' then eventArgs.cancel = true end
        end
    end

    -- Sel's tick first runs 4.4 seconds after Refresh III went out (as above, from its cast time), holds Haste II from
    -- then, and lets it go at its first run 10 seconds on.
    it('holds its next spell for 10 seconds from its first tick with the weapon skill ready', function()
        local gs, cast = ready_mid_cast()
        refuse_savage_blade(gs)
        gs:finish_action()
        gs:gain_buff('Refresh')
        local haste = gs:play_until_action(20)
        assert.same({on_me('Haste II')}, gs:action_entries())
        assert.near(14.7, haste - cast, 0.35)
    end)

    -- Held from the first tick (4.4 seconds after Refresh III), Savage Blade lands at 5 seconds and opens the 8-second
    -- skillchain window, and TP is back at 1000 a second later: Haste II waits for that weapon skill's 10 seconds, not
    -- for what's left of the first one's.
    it('counts 10 seconds from a weapon skill coming ready again inside a skillchain window', function()
        local gs, cast = ready_mid_cast()
        refuse_savage_blade(gs)
        gs.game.monster.claim_id = gs.game.player.id
        gs:finish_action()
        gs:gain_buff('Refresh')
        gs:play(5)
        autoy.lands(gs, 'Savage Blade')
        gs:set_tp(0)
        gs:play(1)
        gs:set_tp(1000)
        local haste = gs:play_until_action(20)
        assert.same({on_me('Haste II')}, gs:action_entries())
        assert.is_true(haste - cast > 15.5 and haste - cast < 18, 'Haste II went ' .. (haste - cast) .. ' s in')
    end)

    it('gives a weapon skill that comes ready again its own 10 seconds', function()
        local gs = ready_mid_cast()
        refuse_savage_blade(gs)
        gs:finish_action()
        gs:gain_buff('Refresh')
        gs:play(8)
        gs:set_tp(0)
        gs:play_until_action(2)
        assert.same({on_me('Haste II')}, gs:action_entries())
        gs:finish_action()
        gs:gain_buff('Haste')
        local ready = gs.game.clock
        gs:set_tp(1000)
        local reraise = gs:play_until_action(20)
        assert.same({on_me('Reraise')}, gs:action_entries())
        assert.is_true(reraise - ready > 10)
    end)
end)
