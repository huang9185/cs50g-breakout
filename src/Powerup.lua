Powerup = Class{}

function Powerup:init(x, skin)
    self.x = x
    self.y = 10

    self.dy = 15

    self.width = 15
    self.height = 16

    self.skin = skin
    
    self.inPlay = true
end

function Powerup:collides(target)
    if self.x > target.x + target.width or target.x > self.x + self.width then
        return false
    end

    if self.y > target.y + target.height or target.y > self.y + self.height then
        return false
    end

    return true
end

function Powerup:hit()
    self.inPlay = false
    gSounds['brick-hit-1']:play()
end

function Powerup:update(dt)
    -- gravity
    self.y = self.y + self.dy * dt
end

function Powerup:render(dt)
    if self.inPlay then
        love.graphics.draw(gTextures['main'], gFrames['powerups'][self.skin],
            self.x, self.y)
    end
end