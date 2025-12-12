local GameState = {};

local function findGameState(gst, gs)
    for i, v in ipairs(gst) do
        if v == gs then
            return i;
        end
    end

    return nil;
end

function GameState:new(gs, def)
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    t.gs = gs;
    t.def = def or "None";

    return t;
end

function GameState:add(gs)
    local g = findGameState(self.gs, gs);

    if not g then
        table.insert(self.gs, gs);
    end
end

function GameState:remove(gs)
    local g = findGameState(self.gs, gs);

    if g then
        table.remove(self.gs, g);
    end
end

function GameState:switch(gs)
    local g = findGameState(self.gs, gs);

    if g ~= nil then
        if self.def ~= gs then
            self.def = gs;
        end
    end
end

return GameState;