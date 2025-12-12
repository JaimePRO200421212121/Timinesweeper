local Frame = {};

local function findElement(e, n)
    for i, v in ipairs(e) do
        if v.n == n then
            return i;
        end
    end

    return nil;
end

function Frame:new(n, x, y, w, h, lw, bgc, fgc, v)
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    t.type = "Frame";
    t.n = n or "Frame";
    t.x = x;
    t.y = y;
    t.w = w;
    t.h = h;
    t.lw = lw;
    t.bgc = bgc;
    t.fgc = fgc;
    t.v = v;
    t.e = {};

    return t;
end

function Frame:add(e)
    if e.n then
        local found = findElement(self.e, e.n);

        if not found and e.type and e.type == "Frame" or e.type == "Textbox" or e.type == "Button" or e.type == "Label" then
            table.insert(self.e, e);
        end
    end
end

function Frame:remove(e)
    if e.n then
        local found = findElement(self.e, e.n);

        if found and e.type and e.type == "Frame" or e.type == "Textbox" or e.type == "Button" or e.type == "Label" then
            table.remove(self.e, found);
        end
    end
end

function Frame:clear()
    for i, _ in ipairs(self.e) do
        if self.e.type == "Frame" or self.e.type == "TextBox" or self.e.type == "Button" or self.e.type == "Label" then
            table.remove(self.e, i);
        end
    end
end

function Frame:update(dt)
    for _, v in pairs(self.e) do
        if v.type == "Frame" or v.type == "Textbox" then
            v:update(dt);
        end
    end
end

function Frame:keypressed(key)
    for _, v in pairs(self.e) do
        if v.type == "Frame" or v.type == "Textbox" then
            v:keypressed(key);
        end
    end
end

function Frame:keyreleased(key)
    for _, v in pairs(self.e) do
        if v.type == "Frame" or v.type == "Textbox" then
            v:keyreleased(key);
        end
    end
end

function Frame:textinput(text)
    for _, v in pairs(self.e) do
        if v.type == "Frame" or v.type == "Textbox" then
            v:textinput(text);
        end
    end
end

function Frame:mousepressed(x, y, button)
    for _, v in pairs(self.e) do
        if v.type == "Frame" or v.type == "Textbox" or v.type == "Button" then
            v:mousepressed(x, y, button);
        end
    end
end

function Frame:mousereleased(x, y, button)
    for _, v in pairs(self.e) do
        if v.type == "Frame" or v.type == "Button" then
            v:mousereleased(x, y, button);
        end
    end
end

function Frame:draw()
    if self.v then
        love.graphics.setColor(self.bgc[1], self.bgc[2], self.bgc[3]);
        love.graphics.rectangle("fill", self.x, self.y, self.w, self.h);

        if self.fgc then
            if self.lw then
                love.graphics.setLineWidth(self.lw);
            end

            love.graphics.setColor(self.fgc[1], self.fgc[2], self.fgc[3]);
            love.graphics.rectangle("line", self.x, self.y, self.w, self.h);
        end

        if #self.e ~= 0 then
            for _, v in pairs(self.e) do
                v:draw();
            end
        end
    end
end

return Frame;