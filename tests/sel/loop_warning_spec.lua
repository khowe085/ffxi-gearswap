local autoy = require('autoy')

-- User-Globals.lua's loop warning, on the lines Sel, the job and gear files and User-Globals.lua send through
-- windower.chat.input.
local line = '/ma "Refresh III" <me>'

local function send(gs, times)
    gs:run(function()
        for _ = 1, times do
            gs.user.windower.chat.input(line)
        end
        gs.game:settle()
    end)
end

local function warnings(gs)
    local found = {}
    for _, text in ipairs(gs:chat()) do
        if text:find('^Loop warning: ') then
            found[#found + 1] = text
        end
    end
    return found
end

describe('The loop warning', function()
    it('names a line sent more than five times in one second', function()
        local gs = autoy.boot()
        send(gs, 6)
        assert.same({'Loop warning: ' .. line .. ' sent 6 times in one second.'}, warnings(gs))
    end)

    it('stays quiet for five sends in one second', function()
        local gs = autoy.boot()
        send(gs, 5)
        assert.same({}, warnings(gs))
    end)

    it('stays quiet for sends spread out over more than a second', function()
        local gs = autoy.boot()
        for _ = 1, 8 do
            send(gs, 1)
            gs:advance(0.25)
        end
        assert.same({}, warnings(gs))
    end)

    it('warns once while the line keeps coming, and again once a second has passed without it', function()
        local gs = autoy.boot()
        send(gs, 12)
        gs:advance(0.5)
        send(gs, 6)
        assert.equal(1, #warnings(gs))
        gs:advance(1.5)
        send(gs, 6)
        assert.equal(1, #warnings(gs))
    end)
end)
