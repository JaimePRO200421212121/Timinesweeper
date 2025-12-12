local GameState = require("libraries.gamestate.lua.GameState");
local Animation = require("libraries.animation.lua.Animation");
local gs;
local animation;

function love.load()
    gs = GameState:new({ "TitleScreen", "Past", "Present", "Future", "Animation", "GameOver" }, "TitleScreen");
    animation = Animation:new(375, 375, true);
end

function love.update(dt)
    if gs.def == "TitleScreen" then
    elseif gs.def == "Past" then
    elseif gs.def == "Present" then
    elseif gs.def == "Future" then
    elseif gs.def == "Animation" then
        animation:update(dt);
    elseif gs.def == "GameOver" then
    end
end


function love.draw()
    if gs.def == "TitleScreen" then
    elseif gs.def == "Past" then
    elseif gs.def == "Present" then
    elseif gs.def == "Future" then
    elseif gs.def == "Animation" then
        animation:draw();
    elseif gs.def == "GameOver" then
    end
end

function love.mousepressed(x, y, button)
    if gs.def == "TitleScreen" then
    elseif gs.def == "Past" then
    elseif gs.def == "Present" then
    elseif gs.def == "Future" then
    elseif gs.def == "Animation" then
    elseif gs.def == "GameOver" then
    end
end

function love.mousereleased(x, y, button)
    if gs.def == "TitleScreen" then
    elseif gs.def == "Past" then
    elseif gs.def == "Present" then
    elseif gs.def == "Future" then
    elseif gs.def == "Animation" then
    elseif gs.def == "GameOver" then
    end
end

function love.keypressed(key)
    if gs.def == "TitleScreen" then
    elseif gs.def == "Past" then
    elseif gs.def == "Present" then
    elseif gs.def == "Future" then
    elseif gs.def == "Animation" then
    elseif gs.def == "GameOver" then
    end
end

function love.keyreleased(key)
    if gs.def == "TitleScreen" then
    elseif gs.def == "Past" then
    elseif gs.def == "Present" then
    elseif gs.def == "Future" then
    elseif gs.def == "Animation" then
    elseif gs.def == "GameOver" then
    end
end

function love.textinput(text)
    if gs.def == "TitleScreen" then
    elseif gs.def == "Past" then
    elseif gs.def == "Present" then
    elseif gs.def == "Future" then
    elseif gs.def == "Animation" then
    elseif gs.def == "GameOver" then
    end
end