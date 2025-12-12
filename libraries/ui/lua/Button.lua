local Button = {};

function Button:new(n, x, y, w, h, lw, fs, txt, bgc, fgc, tc, hc, e, d, fn)
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    t.type = "Button";
    t.n = n or "Button";
    t.c = false;
    t.x = x;
    t.y = y;
    t.w = w;
    t.h = h;
    t.lw = lw;
    t.fs = love.graphics.newFont(fs);
    t.txt = txt;
    t.bgc = bgc;
    t.fgc = fgc;
    t.tc = tc;
    t.hc = hc;
    t.e = e;
    t.d = d;
    t.fn = fn;

    return t;
end

function Button:mousepressed(x, y, button)
    if button == 1 then
        if self.d and self.e and x >= self.x and x <= self.x + self.w and y >= self.y and y <= self.y + self.h then
            if self.c == false then
                self.c = true;
            end
        end
    end
end

function Button:mousereleased(x, y, button)
    if button == 1 then
        if self.d and self.e and x >= self.x and x <= self.x + self.w and y >= self.y and y <= self.y + self.h then
            if self.c == true then
                self.c = false;
                self.fn();
            end
        end
    end
end

function Button:draw()
    if self.d then
        local mx, my = love.mouse.getPosition();
        local hover = self.e and mx >= self.x and mx <= self.x + self.w and my >= self.y and my <= self.y + self.h;

        if hover then
            love.graphics.setColor(self.hc[1], self.hc[2], self.hc[3]);
        else
            love.graphics.setColor(self.bgc[1], self.bgc[2], self.bgc[3]);
        end

        love.graphics.rectangle("fill", self.x, self.y, self.w, self.h);

        if self.fgc then
            if self.lw then
                love.graphics.setLineWidth(self.lw);
            end

            love.graphics.setColor(self.fgc[1], self.fgc[2], self.fgc[3]);

            love.graphics.rectangle("line", self.x, self.y, self.w, self.h);
        end

        love.graphics.setColor(self.tc[1], self.tc[2], self.tc[3]);

        love.graphics.setFont(self.fs);

        local txtw = self.fs:getWidth(self.txt);
        local txth = self.fs:getHeight();

        love.graphics.print(self.txt, self.x + ((self.w - txtw) / 2), self.y + ((self.h - txth) / 2));
    end
end

return Button;