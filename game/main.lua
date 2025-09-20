local player = require("player")

_HEIGHT = love.graphics.getHeight()
_WIDTH = love.graphics.getWidth()

local background = love.graphics.newImage('assets/background.png')

local parallax

local function draw_background(parallax)
  love.graphics.draw(parallax.sprite, parallax.x, 0, 0, _WIDTH/parallax.width, _HEIGHT/parallax.height)
end

function love.load()
  parallax = {
    sprite = background,
    width = background:getWidth(),
    height = background:getHeight(),
    x = 0,
  }
  player.load()
end

function love.update(dt)
  player.update(dt)
end

function love.draw()
  draw_background(parallax)
  player.draw()
end
