local UI = {};
local Button = require("libraries.ui.lua.Button");
local Frame = require("libraries.ui.lua.Frame");
local Label = require("libraries.ui.lua.Label");
local Menu = require("libraries.ui.lua.Menu");
local TextBox = require("libraries.ui.lua.Textbox");

function UI:new()
    local t = {};

    setmetatable(t, self);

    self.__index = self;

    return t;
end

UI.Button = Button;
UI.Frame = Frame;
UI.Label = Label;
UI.Menu = Menu;
UI.TextBox = TextBox;

return UI;