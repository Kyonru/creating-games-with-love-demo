local sound = {}

function sound.load()
  sound.music = love.audio.newSource("assets/sounds/adventures_in_adventureland.mp3", "stream")
  sound.music:setLooping(true)
  sound.music:play()

  sound.sfx = {
    bump = love.audio.newSource("assets/sounds/sfx_bump.ogg", "static"),
    hurt = love.audio.newSource("assets/sounds/sfx_hit.wav", "static"),
    disappear = love.audio.newSource("assets/sounds/sfx_disappear.ogg", "static"),
    move = love.audio.newSource("assets/sounds/sfx_move.wav", "stream"),
    stop = love.audio.newSource("assets/sounds/sfx_stop.ogg", "static"),
    catch = love.audio.newSource("assets/sounds/sfx_catch.ogg", "static"),
  }
end

function sound.update(dt)
  sound.music:setVolume(0.5)
end

function sound.play_bump()
  sound.sfx.bump:play()
end

function sound.play_hurt()
  sound.sfx.hurt:play()
end

function sound.play_disappear()
  sound.sfx.disappear:play()
end

function sound.play_move()
  sound.sfx.move:setVolume(0.5)
  sound.sfx.move:play()
end

function sound.play_stop()
  sound.sfx.stop:play()
end

function sound.play_catch()
  sound.sfx.catch:play()
end

return sound
