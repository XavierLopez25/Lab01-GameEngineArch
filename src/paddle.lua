local love = require("love")
local Paddle = {}

function Paddle.new(config)
  return {
    x = config.x,
    y = config.y,
    w = config.w,
    h = config.h,
    speed = config.speed,
  }
end

function Paddle.update(paddle, dt, screenWidth)
  local moveX = 0

  if love.keyboard.isDown("left", "a") then
    moveX = moveX - 1
  end

  if love.keyboard.isDown("right", "d") then
    moveX = moveX + 1
  end

  paddle.x = paddle.x + moveX * paddle.speed * dt
  paddle.x = math.max(0, math.min(screenWidth - paddle.w, paddle.x))
end

function Paddle.draw(paddle)
  love.graphics.setColor(0.78, 0.78, 0.82, 1)
  love.graphics.rectangle("fill", paddle.x, paddle.y, paddle.w, paddle.h)
end

return Paddle
