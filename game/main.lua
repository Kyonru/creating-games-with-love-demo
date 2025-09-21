local inspect = require("inspect")
local player = require("player")
local obstacles = require("obstacles")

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

  if inspect.inspecting then
    love.graphics.setColor(parallax.inspectingColor)
    love.graphics.setLineWidth(12)
    love.graphics.rectangle("line", parallax.x, 0, _WIDTH, _HEIGHT)
    love.graphics.setColor(1, 1, 1, 1)
  end
end

function love.load()
  parallax_a = {
    sprite = background,
    width = background:getWidth(),
    height = background:getHeight(),
    x = 0,
    inspectingColor = {1, 0, 0, 0.5},
  }
  parallax_b = {
    sprite = background,
    width = background:getWidth(),
    height = background:getHeight(),
    x = _WIDTH,
    inspectingColor = {0, 1, 0, 0.5},
  }
  player.load()
  obstacles.load()
  inspect.load()
end

function love.update(dt)
  parallax_a.x = parallax_a.x-1
  parallax_b.x = parallax_b.x-1
  player.update(dt)
  obstacles.update(dt)
  inspect.update(dt)
end

function love.draw()
  inspect.draw(
    function()
      draw_background(parallax_a)
      draw_background(parallax_b)
      player.draw()
      obstacles.draw()
    end
  )
end

function love.keypressed(key)
  inspect.keypressed(key)
end
