local Animation = {};

function Animation:new(cx, cy, bw)
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    t.cx = cx;
    t.cy = cy;
    t.bw = bw;
    t.ha = 0;
    t.ma = 0;

    return t;
end

function Animation:update(dt)
    if self.bw then
        if self.ma >= 0 then
            self.ma = self.ma - (dt * 1125);
        else
            self.ma = 359 + self.ma;
        end

        if self.ha >= 0 then
            self.ha = self.ha - (dt * 112.5);
        else
            self.ha = 359 + self.ha;
        end
    else
        if self.ma <= 359 then
            self.ma = self.ma + (dt * 1125);
        else
            self.ma = self.ma - 359;
        end

        if self.ha <= 359 then
            self.ha = self.ha + (dt * 112.5);
        else
            self.ha = self.ha - 359;
        end
    end
end

function Animation:draw()
    love.graphics.clear(0, 1, 1);

    love.graphics.setColor(1, 1, 1);
    love.graphics.circle("fill", self.cx, self.cy, 325);

    love.graphics.setColor(0.863, 0.745, 0.255);
    love.graphics.setLineWidth(5);
    love.graphics.circle("line", self.cx, self.cy, 325);

    love.graphics.setColor(0.25, 0.25, 0.25);
    love.graphics.setLineWidth(3);

    for i = 0, 59, 1 do
        love.graphics.push();

        love.graphics.translate(self.cx, self.cy);
        love.graphics.rotate(math.rad(i * 6));

        if i % 5 == 0 then
            love.graphics.line(0, -265, 0, -315);
        else
            love.graphics.line(0, -285, 0, -315);
        end

        love.graphics.pop();
    end

    love.graphics.push();

    love.graphics.translate(self.cx, self.cy);
    love.graphics.rotate(math.rad(self.ma));

    love.graphics.setColor(0.75, 0.75, 0.75);
    love.graphics.setLineWidth(6);
    love.graphics.line(0, 0, 0, -285);

    love.graphics.setColor(0, 0, 0);
    love.graphics.setLineWidth(5);
    love.graphics.line(0, 0, 0, -285);

    love.graphics.pop();

    love.graphics.push();

    love.graphics.translate(self.cx, self.cy);
    love.graphics.rotate(math.rad(self.ha));

    love.graphics.setColor(0.75, 0.75, 0.75);
    love.graphics.setLineWidth(6);
    love.graphics.line(0, 0, 0, -190);

    love.graphics.setColor(0, 0, 0);
    love.graphics.setLineWidth(5);
    love.graphics.line(0, 0, 0, -190);

    love.graphics.pop();

    love.graphics.setColor(0, 0, 0);
    love.graphics.circle("fill", self.cx, self.cy, 10);
end

return Animation;