local player = {}

local PLAYER_SPRITES = {
  IDLE = love.graphics.newImage('assets/player/idle.png'),
}

function player.load()
  player.sprite = PLAYER_SPRITES.IDLE
  player.x = 100
  player.y = 100
  player.width = 64
  player.height = 64
end

function player.update(dt)
end

function player.draw()
  love.graphics.rectangle("line", player.x, player.y, player.width, player.height)
  love.graphics.draw(
    player.sprite,
    player.x,
    player.y,
    0, -- rotation angle,  from 0 to tau
    player.width/player.sprite:getWidth(), -- scale x
    player.height/player.sprite:getHeight(), -- scale y
    0, -- offset x
    32 -- offset y (to center this specific sprite)
  )
end

return player
