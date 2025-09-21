local stars = love.graphics.newImage("assets/star.png")
stars:setFilter("linear", "linear")

local particles = {}

function particles.create_stars()
  local ps = love.graphics.newParticleSystem(stars, 1000)
  ps:setColors(
    115 / 255, -- start color
    95 / 255,
    50 / 255,
    1
  )
  ps:setDirection(math.pi)
  ps:setEmissionArea("borderrectangle", 0, _HEIGHT, 0, false)
  ps:setEmissionRate(1)
  ps:setInsertMode("top")
  ps:setLinearDamping(0.003, 0.004)
  ps:setParticleLifetime(300, 360)
  ps:setSizes(0.025, 0.2)
  ps:setSizeVariation(0.75)
  ps:setRelativeRotation(true)
  ps:setRotation(0, 0.1)
  ps:setSpeed(5, 10)

  local dt = 0.1
  for time = 0, 500, dt do
    ps:update(dt)
  end

  particles.list[#particles.list + 1] = {
    x = _WIDTH + 64,
    y = 0,
    vfx = ps,
  }
end

function particles.load()
  particles.list = {}
  particles.create_stars()
end

function particles.update(dt)
  for i = 1, #particles.list do
    local ps = particles.list[i].vfx
    ps:update(dt)
  end
end

function particles.draw()
  for i = 1, #particles.list do
    local ps = particles.list[i].vfx
    love.graphics.draw(ps, particles.list[i].x, particles.list[i].y)
  end
end

return particles
