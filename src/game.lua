local love = require("love")
local Paddle = require("src.paddle")
local Ball = require("src.ball")
local Blocks = require("src.blocks")
local Collision = require("src.collision")

local Game = {
  width = 960,
  height = 540,
  state = "playing",
  paddle = nil,
  ball = nil,
  blocks = {},
}

local function separateBallFromRect(ball, rect)
  local ballRight = ball.x + ball.w
  local rectRight = rect.x + rect.w
  local ballBottom = ball.y + ball.h
  local rectBottom = rect.y + rect.h

  local overlapLeft = ballRight - rect.x
  local overlapRight = rectRight - ball.x
  local overlapTop = ballBottom - rect.y
  local overlapBottom = rectBottom - ball.y

  local minOverlapX = math.min(overlapLeft, overlapRight)
  local minOverlapY = math.min(overlapTop, overlapBottom)

  if minOverlapX < minOverlapY then
    if ball.x < rect.x then
      ball.x = rect.x - ball.w
    else
      ball.x = rectRight
    end

    return "x"
  end

  if ball.y < rect.y then
    ball.y = rect.y - ball.h
  else
    ball.y = rectBottom
  end

  return "y"
end

function Game.load()
  love.graphics.setBackgroundColor(0.07, 0.09, 0.12, 1)

  Game.state = "playing"

  Game.paddle = Paddle.new({
    x = (Game.width - 120) / 2,
    y = Game.height - 40,
    w = 120,
    h = 16,
    speed = 420,
  })

  Game.ball = Ball.new({
    x = (Game.width - 14) / 2,
    y = Game.height * 0.55,
    w = 14,
    h = 14,
    vx = 180,
    vy = -180,
  })

  Game.blocks = Blocks.createGrid({
    startX = 40,
    startY = 40,
    columns = 10,
    rows = 5,
    blockWidth = 80,
    blockHeight = 24,
    gap = 6,
  })
end

function Game.update(dt)
  if Game.state ~= "playing" then
    return
  end

  Paddle.update(Game.paddle, dt, Game.width)
  Ball.update(Game.ball, dt)

  Game.handleWallCollisions()
  Game.handlePaddleCollision()
  Game.handleBlockCollisions()
  Game.checkWinCondition()
end

function Game.handleWallCollisions()
  if Game.ball.x <= 0 then
    Game.ball.x = 0
    Game.ball.vx = math.abs(Game.ball.vx)
  elseif Game.ball.x + Game.ball.w >= Game.width then
    Game.ball.x = Game.width - Game.ball.w
    Game.ball.vx = -math.abs(Game.ball.vx)
  end

  if Game.ball.y <= 0 then
    Game.ball.y = 0
    Game.ball.vy = math.abs(Game.ball.vy)
  end

  if Game.ball.y + Game.ball.h >= Game.height then
    Game.state = "lose"
    print("Game Over")
    love.event.quit()
  end
end

function Game.handlePaddleCollision()
  if not Collision.rectsOverlap(Game.ball, Game.paddle) then
    return
  end

  local collisionAxis = separateBallFromRect(Game.ball, Game.paddle)

  if collisionAxis == "x" then
    Game.ball.vx = -Game.ball.vx
  else
    Game.ball.vy = -math.abs(Game.ball.vy)
  end

  Ball.increaseSpeed(Game.ball, 1.025)
end

function Game.handleBlockCollisions()
  for index = #Game.blocks, 1, -1 do
    local block = Game.blocks[index]

    if Collision.rectsOverlap(Game.ball, block) then
      local collisionAxis = separateBallFromRect(Game.ball, block)
      table.remove(Game.blocks, index)

      if collisionAxis == "x" then
        Game.ball.vx = -Game.ball.vx
      else
        Game.ball.vy = -Game.ball.vy
      end

      break
    end
  end
end

function Game.checkWinCondition()
  if #Game.blocks == 0 then
    Game.state = "win"
    print("You Win!")
    love.event.quit()
  end
end

function Game.draw()
  Blocks.draw(Game.blocks)
  Paddle.draw(Game.paddle)
  Ball.draw(Game.ball)
  Game.drawHud()
end

function Game.drawHud()
  love.graphics.setColor(1, 1, 1, 1)

  if Game.state == "playing" then
    local controlsText = "Usa las fechas o A/D para moverse."

    love.graphics.print(controlsText, 16, Game.height - 42)
    return
  end

  if Game.state == "win" then
    love.graphics.print("You Win!", 16, Game.height - 26)
    return
  end

  if Game.state == "lose" then
    love.graphics.print("Game Over", 16, Game.height - 26)
  end
end

return Game
