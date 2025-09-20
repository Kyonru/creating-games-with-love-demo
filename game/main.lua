local player = require("player")

_HEIGHT = love.graphics.getHeight()
_WIDTH = love.graphics.getWidth()

function love.load()
  player.load()
end

function love.update(dt)
  player.update(dt)
end

function love.draw()
  player.draw()
end
