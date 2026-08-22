local love = require("love")

local Blocks = {}

local palette = {
  { 0.95, 0.29, 0.29, 1 },
  { 0.96, 0.53, 0.24, 1 },
  { 0.96, 0.82, 0.25, 1 },
  { 0.35, 0.84, 0.38, 1 },
  { 0.26, 0.74, 0.94, 1 },
}

function Blocks.createGrid(config)
  local blocks = {}

  for row = 1, config.rows do
    for col = 1, config.columns do
      local x = config.startX + (col - 1) * (config.blockWidth + config.gap)
      local y = config.startY + (row - 1) * (config.blockHeight + config.gap)

      blocks[#blocks + 1] = {
        x = x,
        y = y,
        w = config.blockWidth,
        h = config.blockHeight,
        color = palette[((row - 1) % #palette) + 1],
      }
    end
  end

  return blocks
end

function Blocks.draw(blocks)
  for _, block in ipairs(blocks) do
    love.graphics.setColor(block.color[1], block.color[2], block.color[3], block.color[4])
    love.graphics.rectangle("fill", block.x, block.y, block.w, block.h)

    love.graphics.setColor(0, 0, 0, 0.15)
    love.graphics.rectangle("line", block.x, block.y, block.w, block.h)
  end
end

return Blocks
