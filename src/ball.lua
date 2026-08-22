local love = require("love")
local Ball = {}

function Ball.new(config)
  return {
    x = config.x,
    y = config.y,
    w = config.w,
    h = config.h,
    vx = config.vx,
    vy = config.vy,
  }
end

function Ball.update(ball, dt)
    ball.x = ball.x + ball.vx * dt
    ball.y = ball.y + ball.vy * dt

end

function Ball.increaseSpeed(ball, factor)
    ball.vx = ball.vx * factor
    ball.vy = ball.vy * factor
end

function Ball.draw(ball)
  love.graphics.setColor(0.95, 0.95, 0.95, 1)
  love.graphics.rectangle("fill", ball.x, ball.y, ball.w, ball.h)
end

return Ball
