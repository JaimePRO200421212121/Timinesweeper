local Textbox = {};
local utf8 = require("utf8");

local function isValidUTF8(str)
    return utf8.len(str) ~= nil;
end

function Textbox:new(n, x, y, w, h, lw, txt, pht, bgc, fgc, hc, tc, lc, phc, e)
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    t.type = "TextBox";
    t.n = n or "Textbox";
    t.x = x;
    t.y = y;
    t.w = w;
    t.h = h;
    t.lw = lw;
    t.bgc = bgc;
    t.fgc = fgc;
    t.hc = hc;
    t.tc = tc;
    t.lc = lc;
    t.phc = phc;
    t.c = 0;
    t.txt = txt;
    t.pht = pht;
    t.e = e;
    t.a = false;
    t.lv = true;
    t.lt = 0;
    t.lbr = 0.5;
    t.tch = false;
    t.k = {
        bs = false;
        del = false;
        left = false;
        right = false;
    };
    t.kt = {
        bs = 0;
        del = 0;
        left = 0;
        right = 0;
    };

    return t;
end

function Textbox:update(dt)
    if self.a then
        self.lt = self.lt + dt;

        if self.lt >= self.lbr then
            self.lt = self.lt - self.lbr;
            self.lv = not self.lv;
        end

        if self.k.bs then
            self.kt.bs = self.kt.bs + dt;

            if self.kt.bs >= 0.2 then
                self:deletePrevious();
                self.kt.bs = 0;
            end
        end

        if self.k.del then
            self.kt.del = self.kt.del + dt;

            if self.kt.del >= 0.2 then
                self:deleteNext();
                self.kt.del = 0;
            end
        end

        if self.k.left then
            self.kt.left = self.kt.left + dt;

            if self.kt.left >= 0.2 then
                self:moveText("left");
                self.kt.left = 0;
            end
        end

        if self.k.right then
            self.kt.right = self.kt.right + dt;

            if self.kt.right >= 0.2 then
                self:moveText("right");
                self.kt.right = 0;
            end
        end
    end
end

function Textbox:deletePrevious()
    if self.c > 0 then
        local byteoffset = utf8.offset(self.txt, -1, self.c + 1);

        if byteoffset and byteoffset > 0 then
            self.txt = self.txt:sub(1, byteoffset - 1) .. self.txt:sub(self.c + 1);
            self.c = byteoffset - 1;
            self.tch = true;
        end
    end
end

function Textbox:deleteNext()
    if self.c < #self.txt then
        local byteoffset = utf8.offset(self.txt, 2, self.c + 1);

        if byteoffset and byteoffset <= #self.txt then
            self.txt = self.txt:sub(1, self.c) .. self.txt:sub(byteoffset);
            self.tch = true;
        end
    end
end

function Textbox:moveText(direction)
    if direction == "left" then
        if self.c > 0 then
            local byteoffset = utf8.offset(self.txt, -1, self.c + 1);

            if byteoffset and byteoffset > 0 then
                self.c = byteoffset - 1;
            end
        end
    elseif direction == "right" then
        if self.c < #self.txt then
            local byteoffset = utf8.offset(self.txt, 2, self.c + 1);

            if byteoffset <= #self.txt then
                self.c = self.c + utf8.len(self.txt:sub(self.c + 1, byteoffset - 1));
            end
        end
    end
end

function Textbox:keypressed(key)
    if self.a then
        if key == "backspace" then
            self.k.bs = true;
            self.kt.bs = 0;
            self:deletePrevious();
        elseif key == "delete" then
            self.k.del = true;
            self.kt.del = 0;
            self:deleteNext();
        elseif key == "left" then
            self.k.left = true;
            self.kt.left = 0;
            self:moveText("left");
        elseif key == "right" then
            self.k.right = true;
            self.kt.right = 0;
            self:moveText("right");
        elseif key == "return" then
            self.a = false;
        end
    end
end

function Textbox:keyreleased(key)
    if key == "backspace" then
        self.k.bs = false;
    elseif key == "delete" then
        self.k.del = false;
    elseif key == "left" then
        self.k.left = false;
    elseif key == "right" then
        self.k.right = false;
    end
end

function Textbox:textinput(text)
    if self.a then
        if isValidUTF8(text) then
            local maxlength = self.w - 10;
            local newTxt = self.txt:sub(1, self.c) .. text .. self.txt:sub(self.c + 1);
            local txtWidth = love.graphics.getFont():getWidth(newTxt);

            if txtWidth <= maxlength then
                self.txt = newTxt;
                self.c = self.c + utf8.len(text);
                self.tch = true;
            end
        end
    end
end

function Textbox:mousepressed(x, y, button)
    if button == 1 then
        if self.e and x > self.x and x < self.x + self.w and y > self.y and y < self.y + self.h then
            self.a = true;

            local mx = x - self.x - 5;
            self.c = 0;

            for i = 1, #self.txt do
                local charWidth = love.graphics.getFont():getWidth(self.txt:sub(i, i));

                if mx < charWidth / 2 then
                    break;
                end

                mx = mx - charWidth;
                self.c = i;
            end
        else
            self.a = false;
        end
    end
end

function Textbox:textChanged()
    if self.tch then
        self.tch = false;
        return true;
    end

    return false;
end

function Textbox:draw()
    local mx, my = love.mouse.getPosition();
    local hover = mx > self.x and mx < self.x + self.w and my > self.y and my < self.y + self.h;

    if hover or self.a then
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

    if self.a or self.txt:len() > 0 then
        local txtw = love.graphics.getFont():getWidth(self.txt);
        local txth = love.graphics.getFont():getHeight();

        love.graphics.setColor(self.tc[1], self.tc[2], self.tc[3]);

        local txtx = self.x + ((self.w - txtw) / 2);

        love.graphics.print(self.txt, txtx, self.y + ((self.h - txth) / 2));
    else
        if self.pht:len() > 0 then
            local phtw = love.graphics.getFont():getWidth(self.pht);
            local phth = love.graphics.getFont():getHeight();

            love.graphics.setColor(self.phc[1], self.phc[2], self.phc[3]);
            love.graphics.print(self.pht, self.x + ((self.w - phtw) / 2), self.y + ((self.h - phth) / 2));
        end
    end

    if self.a and self.lv then
        love.graphics.setColor(self.lc[1], self.lc[2], self.lc[3]);

        local ascent = love.graphics.getFont():getAscent();
        local txtBeforeCursor = self.txt:sub(1, self.c);
        local textWidth = love.graphics.getFont():getWidth(txtBeforeCursor);
        local cx = self.x + ((self.w - love.graphics.getFont():getWidth(self.txt)) / 2) + textWidth;
        local cy1 = self.y + ((self.h / 2) + (ascent / 2));
        local cy2 = self.y + ((self.h / 2) - (ascent / 2));

        love.graphics.line(cx, (cy1 + ((love.graphics.getFont():getHeight() * 0.75) / 2)), cx, (cy2 - ((love.graphics.getFont():getHeight() * 0.75) / 2)));
    end
end

return Textbox;