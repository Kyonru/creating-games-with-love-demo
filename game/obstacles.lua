local obstacles = {}
local block = love.graphics.newImage('assets/block.png')

function obstacles.load()
  obstacles.list = {}
  obstacles.spawn_timer = 0
  obstacles.spawn_interval = 5
end

function obstacles.update(dt)
  obstacles.spawn_timer = obstacles.spawn_timer + dt
  if obstacles.spawn_timer > obstacles.spawn_interval then
    obstacles.spawn_timer = 0
    local obstacle_height = math.random(32, _HEIGHT/4)
    local obstacle_y = math.random(0, _HEIGHT - obstacle_height)

    local obstacle_width = math.random(32, 128)
    table.insert(obstacles.list, {
      x = _WIDTH,
      y = obstacle_y,
      width = obstacle_height,
      height = obstacle_height
    })
  end

  for i, wall in ipairs(obstacles.list) do
    wall.x = wall.x - 1.5 * dt * 60
    if wall.x + wall.width < 0 then
      table.remove(obstacles.list, i)
    end
  end
end

function obstacles.draw()
  for i = 1, #obstacles.list do
    local obstacle = obstacles.list[i]
    love.graphics.rectangle("line", obstacle.x, obstacle.y, obstacle.width, obstacle.height)
    love.graphics.draw(
      block,
      obstacle.x, obstacle.y,
      0,
      obstacle.width/block:getWidth(),
      obstacle.height/block:getHeight()
    )
  end
end

return obstacles
