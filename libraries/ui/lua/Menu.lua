local Menu = {};

local function findElement(e, n)
    for i, v in ipairs(e) do
        if v.n == n then
            return i;
        end
    end

    return nil;
end

function Menu:new(bgc)
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    t.bgc = bgc;
    t.e = {};

    return t;
end

function Menu:add(e)
    if e.n then
        local found = findElement(self.e, e.n);

        if not found and e.type and e.type == "Button" or e.type == "Label" or e.type == "TextBox" or e.type == "Frame" then
            table.insert(self.e, e);
        end
    end
end

function Menu:remove(e)
    if e.n then
        local found = findElement(self.e, e.n);

        if found and e.type and e.type == "Button" or e.type == "Label" or e.type == "TextBox" or e.type == "Frame" then
            table.remove(self.e, found);
        end
    end
end

function Menu:clear()
    for i, _ in ipairs(self.e) do
        if self.e.type == "Button" or self.e.type == "Label" or self.e.type == "TextBox" or self.e.type == "Frame" then
            table.remove(self.e, i);
        end
    end
end

function Menu:update(dt)
    for _, v in pairs(self.e) do
        if v.type == "TextBox" or v.type == "Frame" then
            v:update(dt);
        end
    end
end

function Menu:keypressed(key)
    for _, v in pairs(self.e) do
        if v.type == "TextBox" or v.type == "Frame" then
            v:keypressed(key);
        end
    end
end

function Menu:keyreleased(key)
    for _, v in pairs(self.e) do
        if v.type == "TextBox" or v.type == "Frame" then
            v:keyreleased(key);
        end
    end
end

function Menu:textinput(text)
    for _, v in pairs(self.e) do
        if v.type == "TextBox" or v.type == "Frame" then
            v:textinput(text);
        end
    end
end

function Menu:mousepressed(x, y, button)
    for _, v in pairs(self.e) do
        if v.type == "Button" or v.type == "TextBox" or v.type == "Frame" then
            v:mousepressed(x, y, button);
        end
    end
end

function Menu:mousereleased(x, y, button)
    for _, v in pairs(self.e) do
        if v.type == "Button" or v.type == "Frame" then
            v:mousereleased(x, y, button);
        end
    end
end

function Menu:draw()
    if type(self.bgc) == "userdata" then
        love.graphics.draw(self.bgc, love.graphics.getWidth(), love.graphics.getHeight());
    elseif type(self.bgc) == "table" then
        love.graphics.clear(self.bgc[1], self.bgc[2], self.bgc[3]);
    end

    if #self.e ~= 0 then
        for _, v in pairs(self.e) do
            v:draw();
        end
    end
end

return Menu;