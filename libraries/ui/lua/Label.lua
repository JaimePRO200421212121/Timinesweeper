local Label = {};

function Label:new(n, x, y, w, h, lw, fs, txt, bgc, fgc, tc)
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    t.type = "Label";
    t.n = n or "Label";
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

    return t;
end

function Label:draw()
    love.graphics.setColor(self.bgc[1], self.bgc[2], self.bgc[3]);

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

return Label;