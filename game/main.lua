local player = require("player")

_HEIGHT = love.graphics.getHeight()
_WIDTH = love.graphics.getWidth()

local background = love.graphics.newImage('assets/background.png')

local parallax_a
local parallax_b

local function draw_background(parallax)
  if (parallax.x < -_WIDTH) then
    parallax.x = _WIDTH-1
  end
  love.graphics.draw(parallax.sprite, parallax.x, 0, 0, _WIDTH/parallax.width, _HEIGHT/parallax.height)
end

function love.load()
  parallax_a = {
    sprite = background,
    width = background:getWidth(),
    height = background:getHeight(),
    x = 0,
  }
  parallax_b = {
    sprite = background,
    width = background:getWidth(),
    height = background:getHeight(),
    x = _WIDTH,
  }
  player.load()
end

function love.update(dt)
  parallax_a.x = parallax_a.x-1
  parallax_b.x = parallax_b.x-1
  player.update(dt)
end

function love.draw()
  draw_background(parallax_a)
  draw_background(parallax_b)
  player.draw()
end
