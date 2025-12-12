local Utils = {};

function Utils:new()
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    return t;
end

function Utils:round(n, d)
    local res = 0;
    local exp = 10 ^ d;
    local dp = n % 1;

    if dp >= 0.5 then
        res = (math.ceil(n * exp) / exp);
    else
        res = (math.floor(n * exp) / exp);
    end

    return res;
end

return Utils;