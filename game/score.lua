local score = {}

function score.load()
  score.score = 0
  score.font = love.graphics.newFont("assets/sniglet.otf", 32)
  score.x = _WIDTH - score.font:getWidth("0000")
  score.y = 16
end

function score.update(dt)
  score.score = score.score + dt
end

function score.draw()
  love.graphics.setFont(score.font)
  love.graphics.print(math.floor(score.score), score.x, score.y)
end

function score.get()
  return score.score
end

return score
