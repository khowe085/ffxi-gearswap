local commy = require('commy')
local harness = require('harness')

-- Vanar's own dark knight file, data/Vanar/Vanar_Drk_Gear.lua, with Auto Buff Mode off whatever the file starts it
-- on, settled past what Sel and User-Globals.lua do in the seconds after a load.
local function boot(options)
    options = options or {}
    options.character, options.main_job = 'Vanar', 'DRK'
    options.sub_job = options.sub_job or 'SAM'
    options.items = options.items or {}
    options.user = function(user) user.state.AutoBuffMode:set('Off') end
    local gs = harness.boot(options)
    gs:play(harness.sel_load_time + 1)
    gs:forget()
    return gs
end

-- Answers the ability just used, giving its buff and recast unless refused, then plays at most a second, well inside
-- the chain's 5 second wait for an answer, for the next action.
local function ability_answered(gs, name, refused)
    gs:traffic()
    gs:finish_action()
    if not refused then
        gs.game:start_ability_recast(name, 300)
        gs:gain_buff(name)
    end
    gs:play_until_action(1)
end

local function drain_pressed(gs, name)
    gs:type('/ma "' .. (name or 'Drain III') .. '" <t>')
    gs:play_until_action(1)
end

local function said(gs, text)
    for _, line in ipairs(gs:chat()) do
        if line == text then return true end
    end
    return false
end

describe('Vanar\'s DRK drain', function()
    it('waits for Nether Void first when it is ready', function()
        local gs = boot()
        drain_pressed(gs)
        assert.same({'Nether Void'}, gs:actions())
    end)

    it('uses Dark Seal once Nether Void is answered', function()
        local gs = boot()
        drain_pressed(gs)
        ability_answered(gs, 'Nether Void')
        assert.same({'Dark Seal'}, gs:actions())
    end)

    it('goes out at the target once both are answered', function()
        local gs = boot()
        drain_pressed(gs)
        ability_answered(gs, 'Nether Void')
        ability_answered(gs, 'Dark Seal')
        assert.same({{action = 'Drain III', target = 'Apex Toad'}}, gs:action_entries())
    end)

    it('uses both abilities for Auto Buff Mode\'s Drain II, in combat', function()
        local gs = boot()
        gs.user.buff_spell_lists = {Test = {{Name = 'Drain II', Buff = 'Max HP Boost', SpellID = 246, When = 'Combat'}}}
        gs.user.state.AutoBuffMode:options('Off', 'Test')
        gs.user.state.AutoBuffMode:set('Test')
        gs.user.state.Stance:set('None')
        gs:engage()
        gs:monster_hits()
        gs:traffic()
        gs:play_until_action(3)
        assert.same({{action = 'Nether Void', target = 'Vanar'}}, gs:action_entries())
        ability_answered(gs, 'Nether Void')
        assert.same({'Dark Seal'}, gs:actions())
    end)

    it('counts an ability whose recast reads under the latency as ready', function()
        local gs = boot()
        gs.game:start_ability_recast('Dark Seal', 0.3)
        drain_pressed(gs)
        ability_answered(gs, 'Nether Void')
        assert.same({'Dark Seal'}, gs:actions())
    end)

    it('says so when an ability gets no answer, and goes on without it', function()
        local gs = boot()
        drain_pressed(gs)
        gs:play(5.5)
        assert.is_true(said(gs, 'Drain chain: no answer to Nether Void in 5 seconds, going on without it.'))
    end)

    it('goes out once both are answered even when the server refused them, without starting over', function()
        local gs = boot()
        drain_pressed(gs)
        ability_answered(gs, 'Nether Void', true)
        ability_answered(gs, 'Dark Seal', true)
        assert.same({'Drain III'}, gs:actions())
    end)

    it('passes over an ability that gets no answer in 5 seconds', function()
        local gs = boot()
        drain_pressed(gs)
        gs:traffic()
        gs:play(4.5)
        assert.same({}, gs:actions())
        gs:play_until_action(1)
        assert.same({'Dark Seal'}, gs:actions())
    end)

    it('drops another drain pressed between its abilities, and goes on with its own', function()
        local gs = boot()
        drain_pressed(gs)
        gs:traffic()
        gs:finish_action()
        gs:type('/ma "Drain II" <t>')
        gs:play_until_action(1)
        assert.same({'Dark Seal'}, gs:actions())
    end)

    it('starts no chain while asleep, so the next drain once awake gets its abilities', function()
        local gs = boot({buffs = {'Sleep'}})
        gs:type('/ma "Drain III" <t>')
        gs:play(1)
        gs:lose_buff('Sleep')
        gs:traffic()
        drain_pressed(gs)
        assert.same({'Nether Void'}, gs:actions())
    end)

    it('waits for the abilities again for the next drain once one has gone out', function()
        local gs = boot()
        drain_pressed(gs)
        ability_answered(gs, 'Nether Void', true)
        ability_answered(gs, 'Dark Seal', true)
        gs:traffic()
        gs:finish_action()
        gs:play(5)
        gs:traffic()
        drain_pressed(gs, 'Drain II')
        assert.same({'Nether Void'}, gs:actions())
    end)

    it('uses neither ability while Nether Void is on recast', function()
        local gs = boot()
        gs.game:start_ability_recast('Nether Void', 300)
        drain_pressed(gs, 'Drain II')
        assert.same({'Drain II'}, gs:actions())
    end)

    it('uses neither ability while Dark Seal is still on recast, though Nether Void is ready', function()
        local gs = boot()
        gs.game:start_ability_recast('Dark Seal', 4)
        drain_pressed(gs, 'Drain II')
        assert.same({'Drain II'}, gs:actions())
    end)

    it('goes on with Dark Seal alone when Nether Void\'s buff is already up, its recast still running', function()
        local gs = boot({buffs = {'Nether Void'}})
        gs.game:start_ability_recast('Nether Void', 250)
        drain_pressed(gs, 'Drain II')
        assert.same({'Dark Seal'}, gs:actions())
    end)

    it('uses Nether Void alone when Dark Seal isn\'t one of the character\'s abilities', function()
        local gs = boot({abilities = {'Nether Void'}})
        drain_pressed(gs, 'Drain II')
        assert.same({'Nether Void'}, gs:actions())
        ability_answered(gs, 'Nether Void')
        assert.same({'Drain II'}, gs:actions())
    end)

    it('goes out at once with both on recast', function()
        local gs = boot()
        gs.game:start_ability_recast('Nether Void', 300)
        gs.game:start_ability_recast('Dark Seal', 300)
        gs:type('/ma "Drain" <t>')
        assert.same({'Drain'}, gs:actions())
    end)

    it('goes out at once with both up', function()
        local gs = boot({buffs = {'Nether Void', 'Dark Seal'}})
        gs:type('/ma "Drain" <t>')
        assert.same({'Drain'}, gs:actions())
    end)

    it('goes out at once under Amnesia, which stops the abilities', function()
        local gs = boot({buffs = {'Amnesia'}})
        gs:type('/ma "Drain" <t>')
        assert.same({'Drain'}, gs:actions())
    end)

    it('spends neither ability while silenced', function()
        local gs = boot({buffs = {'Silence'}})
        gs:type('/ma "Drain III" <t>')
        gs:play(1)
        assert.same({}, gs:actions())
    end)

    it('spends neither ability while the drain is on recast', function()
        local gs = boot()
        gs.game:start_spell_recast('Drain III', 30)
        gs:type('/ma "Drain III" <t>')
        gs:play(1)
        assert.same({}, gs:actions())
    end)

    it('spends neither ability without the MP for the drain', function()
        local gs = boot()
        gs.game.player.vitals.mp = 10
        gs:type('/ma "Drain III" <t>')
        gs:play(1)
        assert.same({}, gs:actions())
    end)

    it('leaves other dark magic alone', function()
        local gs = boot()
        gs:type('/ma "Absorb-STR" <t>')
        assert.same({'Absorb-STR'}, gs:actions())
    end)

    -- An ability out and not yet answered keeps the chain from starting, so the drain is dropped and nothing goes out.
    it('has Auto Buff Mode wait half a second to send again a drain dropped while an action is out', function()
        local gs = boot()
        gs.user.buff_spell_lists = {Test = {{Name = 'Drain III', Buff = 'Max HP Boost', SpellID = 880, When = 'Combat'}}}
        gs.user.state.AutoBuffMode:options('Off', 'Test')
        gs.user.state.Stance:set('None')
        gs:engage()
        gs:monster_hits()
        gs:type('/ja "Nether Void" <me>')
        gs.user.state.AutoBuffMode:set('Test')
        local sent = commy.record_input_times(gs, '/ma "Drain III" <t>')
        gs:play(2)
        assert.is_true(#sent >= 2)
        assert.is_true(commy.shortest_gap(sent) >= 0.5)
    end)
end)
