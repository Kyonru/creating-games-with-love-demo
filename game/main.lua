local inspect = require("inspect")
local player = require("player")
local obstacles = require("obstacles")
local background = require("background")
local particles = require("particles")
local score = require("score")
local sound = require("sound")

_HEIGHT = love.graphics.getHeight()
_WIDTH = love.graphics.getWidth()

local clouds_front = love.graphics.newImage("assets/clouds/clouds_front.png")
clouds_front:setFilter("linear", "nearest")
local clouds_back = love.graphics.newImage("assets/clouds/clouds_back.png")
clouds_front:setFilter("linear", "nearest")

function love.load()
  player.load()
  obstacles.load()
  inspect.load()
  particles.load()
  score.load()
  sound.load()
  background.load(2 / 255, 29 / 255, 53 / 255, 1)
  background.create_infinite_parallax(clouds_back, _HEIGHT / 1.75, 0.5)
  background.create_infinite_parallax(clouds_front, _HEIGHT / 2.4, 1)
end

function love.update(dt)
  background.update(dt)
  player.update(dt)
  obstacles.update(dt)
  inspect.update(dt)
  particles.update(dt)
  score.update(dt)
  sound.update(dt)
end

function love.draw()
  inspect.draw(function()
    particles.draw()
    background.draw()
    player.draw()
    obstacles.draw()
    score.draw()
  end)
end

function love.keypressed(key)
  inspect.keypressed(key)
end
